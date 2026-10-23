#include "my_ocm.h"
#include "xil_io.h"
#include "xil_cache.h"
#include "xil_printf.h"
#include "xiltimer.h"

static UINTPTR OcmBankBase(u32 bank_id)
{
    return OCM_BANK0_BASEADDR + ((UINTPTR)bank_id * OCM_BANK_SIZE_BYTES);
}

int InitOcm(ocm_header_t *ocm)
{
    if (ocm == NULL) {
        xil_printf("OCM Struct does not exist!\r\n");
        return 1;
    }

    ocm->magic = OCM_FRAME_MAGIC;
    ocm->version = OCM_FRAME_VERSION;
    ocm->header_size = sizeof(ocm_header_t);
    ocm->frame_id = 0;
    ocm->bank_id = 0;
    ocm->bank_base = (u32)OcmBankBase(0);
    ocm->payload_size = OCM_BANK_SIZE_BYTES;
    ocm->timestamp_ticks = 0;
    xil_printf("COUNTS_PER_SECOND = %llu\r\n", (u64)COUNTS_PER_SECOND);
    return 0;
}

int updateOcm(ocm_header_t *ocm) 
{
    XTime now;

    if (ocm == NULL) {
        xil_printf("OCM Struct does not exist!\r\n");
        return 1;
    }

    ocm->frame_id++;
    ocm->bank_base = (u32)OcmBankBase(ocm->bank_id);
    ocm->payload_size = OCM_BANK_SIZE_BYTES;
    XTime_GetTime(&now);
    ocm->timestamp_ticks = now; 
    return 0;
}

int advanceOcmBank(ocm_header_t *ocm)
{
    if (ocm == NULL) {
        xil_printf("OCM Struct does not exist!\r\n");
        return 1;
    }

    ocm->bank_id = (u32)((ocm->bank_id + 1U) % OCM_NUM_BANKS);
    ocm->bank_base = (u32)OcmBankBase(ocm->bank_id);

    return 0;
}