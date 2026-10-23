#ifndef __MY_IRQ_H_
#define __MY_IRQ_H_

#ifdef __cplusplus
extern "C" {
#endif

#include "xil_types.h"
#include "xparameters.h"
#include "xparameters_ps.h"
#include "xstatus.h"

#define PL_IRQ_ID              XPS_FPGA0_INT_ID

#define INTC_BASE_ADDR         XPAR_SCUGIC_CPU_BASEADDR
#define INTC_DIST_BASE_ADDR    XPAR_SCUGIC_DIST_BASEADDR

extern volatile unsigned int pl_irq_count;
extern volatile unsigned int pl_irq_seen;

void PlIrqHandler(void *CallbackRef);
int setupPlInterrupt(void);
void enablePlInterrupt(void);
void disablePlInterrupt(void);

#ifdef __cplusplus
}
#endif

#endif