/*
 * Recovery wrapper for the Xilinx lwIP GEM PHY setup routine.
 *
 * The ZCU104 DP83867 occasionally remains in a state where the first
 * auto-negotiation attempt times out, especially when only the RPU image is
 * restarted.  The BSP routine already performs the TI software reset and
 * complete PHY configuration.  Retrying that routine is therefore safer than
 * duplicating only part of the DP83867 initialization in the application.
 */

#include "netif/xemacpsif.h"
#include "sleep.h"
#include "xemac_ieee_reg.h"
#include "xil_printf.h"
#include "xstatus.h"

#define PHY_SETUP_MAX_ATTEMPTS 3U

/* Provided by liblwip220.a; --wrap redirects its callers to the function below. */
u32_t __real_phy_setup_emacps(XEmacPs *xemacpsp, u32_t phy_addr);

static void phy_dump_status(XEmacPs *xemacpsp, u32_t phy_addr)
{
	u16_t bmcr = 0U;
	u16_t bmsr_latched = 0U;
	u16_t bmsr_current = 0U;
	u16_t phy_id1 = 0U;
	u16_t phy_id2 = 0U;
	u16_t phy_status = 0U;

	(void)XEmacPs_PhyRead(xemacpsp, phy_addr,
				IEEE_CONTROL_REG_OFFSET, &bmcr);
	/* BMSR link status is latch-low, so retain both consecutive reads. */
	(void)XEmacPs_PhyRead(xemacpsp, phy_addr,
				IEEE_STATUS_REG_OFFSET, &bmsr_latched);
	(void)XEmacPs_PhyRead(xemacpsp, phy_addr,
				IEEE_STATUS_REG_OFFSET, &bmsr_current);
	(void)XEmacPs_PhyRead(xemacpsp, phy_addr, 2U, &phy_id1);
	(void)XEmacPs_PhyRead(xemacpsp, phy_addr, 3U, &phy_id2);
	(void)XEmacPs_PhyRead(xemacpsp, phy_addr,
				IEEE_SPECIFIC_STATUS_REG, &phy_status);

	xil_printf("PHY %d diagnostics: ID=%04x:%04x BMCR=%04x "
		   "BMSR=%04x/%04x PHYSTS=%04x\r\n",
		   (int)phy_addr, (unsigned int)phy_id1, (unsigned int)phy_id2,
		   (unsigned int)bmcr, (unsigned int)bmsr_latched,
		   (unsigned int)bmsr_current, (unsigned int)phy_status);
}

u32_t __wrap_phy_setup_emacps(XEmacPs *xemacpsp, u32_t phy_addr)
{
	static int initial_setup_complete;
	u32_t attempt;
	u32_t max_attempts = initial_setup_complete ? 1U : PHY_SETUP_MAX_ATTEMPTS;
	u32_t link_speed = XST_FAILURE;

	for (attempt = 1U; attempt <= max_attempts; ++attempt) {
		xil_printf("PHY setup attempt %d/%d (address %d)\r\n",
			   (int)attempt, (int)max_attempts,
			   (int)phy_addr);

		/*
		 * For the ZCU104 TI PHY this performs the DP83867 0x1f software
		 * reset, BMCR reset, RGMII tuning and a fresh auto-negotiation.
		 */
		link_speed = __real_phy_setup_emacps(xemacpsp, phy_addr);
		if (link_speed != XST_FAILURE) {
			initial_setup_complete = 1;
			return link_speed;
		}

		phy_dump_status(xemacpsp, phy_addr);
		if (attempt < max_attempts) {
			xil_printf("Retrying PHY reset and auto-negotiation...\r\n");
			sleep(1U);
		}
	}

	xil_printf("PHY setup failed after %d attempt(s)\r\n",
		   (int)max_attempts);
	return XST_FAILURE;
}
