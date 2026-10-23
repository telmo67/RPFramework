#ifndef __MY_OCM_H_
#define __MY_OCM_H_

#ifdef __cplusplus
extern "C" {
#endif

#include "xil_types.h"

#define OCM_BANK_SIZE_BYTES   0x00010000U
#define OCM_BANK0_BASEADDR    0xFFFC0000U
#define OCM_NUM_BANKS         4U

#define OCM_FRAME_MAGIC       0xF00DBABEU  
#define OCM_FRAME_VERSION     1U

typedef struct __attribute__((packed)) ocm_header {
    u32 magic;                // Magic Number 
    u16 version;              // Version number  
    u16 header_size;          // Header Size
    u32 frame_id;             // Frame ID
    u32 bank_id;              // Bank ID   
    u32 bank_base;            // Bank base address  
    u32 payload_size;         // Size of Payload
    u64 timestamp_ticks;      // Frame Timestamp
} ocm_header_t;               // 32 bytes total

int InitOcm(ocm_header_t*);
int updateOcm(ocm_header_t*);
int advanceOcmBank(ocm_header_t *ocm);

#ifdef __cplusplus
}
#endif

#endif