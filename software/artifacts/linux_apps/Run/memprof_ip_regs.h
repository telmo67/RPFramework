#ifndef MEMPROF_IP_REGS_H
#define MEMPROF_IP_REGS_H

#define IP_BASE     0x80020000U

// Control Reg bits
#define EN_pos      0
#define CLR_pos     1 

// Control Reg mask
#define EN_mask       0xFFFFFFFE
#define CLR_mask      0xFFFFFFFD

typedef struct memprof_ip_regs {
    uint32_t ctrl;
} memprof_ip_regs_t;

#define PAGE_MASK               0xFFF

#endif