#include "my_irq.h"

#include "xil_printf.h"
#include "xscugic.h"
#include "xscugic_hw.h"

volatile unsigned int pl_irq_count = 0;
volatile unsigned int pl_irq_seen  = 0;

void PlIrqHandler(void *CallbackRef)
{
    (void)CallbackRef;

    pl_irq_count++;
    pl_irq_seen = 1;
}

int setupPlInterrupt(void)
{
    /*
     * IMPORTANT:
     * Do NOT call:
     *
     *   Xil_ExceptionInit()
     *   XScuGic_DeviceInitialize()
     *   XScuGic_CfgInitialize()
     *   Xil_ExceptionRegisterHandler()
     *   Xil_ExceptionEnableMask()
     *
     * The lwIP/SDT platform already owns the interrupt system.
     *
     * Here we only add a new handler entry for interrupt ID 121.
     */

    XScuGic_RegisterHandler(INTC_BASE_ADDR,
                            PL_IRQ_ID,
                            (Xil_ExceptionHandler)PlIrqHandler,
                            NULL);

    /*
     * Priority 0xA0.
     * Trigger 0x3 = edge/rising.
     * This matches your PL interrupt metadata.
     */
    XScuGic_SetPriTrigTypeByDistAddr(INTC_DIST_BASE_ADDR,
                                     PL_IRQ_ID,
                                     0xA0,
                                     0x3);

    /*
     * Clear any stale pending edge.
     */
    XScuGic_WriteReg(INTC_DIST_BASE_ADDR,
                     XSCUGIC_PENDING_CLR_OFFSET + ((PL_IRQ_ID / 32U) * 4U),
                     1U << (PL_IRQ_ID % 32U));

    XScuGic_EnableIntr(INTC_DIST_BASE_ADDR, PL_IRQ_ID);

    xil_printf("PL IRQ registered using existing GIC setup, ID=%u\r\n",
               PL_IRQ_ID);

    return XST_SUCCESS;
}

void enablePlInterrupt(void)
{
    XScuGic_WriteReg(INTC_DIST_BASE_ADDR,
                     XSCUGIC_PENDING_CLR_OFFSET + ((PL_IRQ_ID / 32U) * 4U),
                     1U << (PL_IRQ_ID % 32U));

    XScuGic_EnableIntr(INTC_DIST_BASE_ADDR, PL_IRQ_ID);
}

void disablePlInterrupt(void)
{
    XScuGic_DisableIntr(INTC_DIST_BASE_ADDR, PL_IRQ_ID);
}