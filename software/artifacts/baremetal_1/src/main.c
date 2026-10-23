
/** 
 * Bao, a Lightweight Static Partitioning Hypervisor 
 *
 * Copyright (c) Bao Project (www.bao-project.org), 2019-
 *
 * Authors:
 *      Jose Martins <jose.martins@bao-project.org>
 *      Sandro Pinto <sandro.pinto@bao-project.org>
 *
 * Bao is free software; you can redistribute it and/or modify it under the
 * terms of the GNU General Public License version 2 as published by the Free
 * Software Foundation, with a special exception exempting guest code from such
 * license. See the COPYING file in the top-level directory for details. 
 *
 */

#include <core.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h> 
#include <cpu.h>
#include <wfi.h>
#include <spinlock.h>
#include <plat.h>
#include <irq.h>
#include <uart.h>
#include <timer.h>

/* Guest Configs */
#define BAREMETAL_BASE          0x20000000ULL
#define BAREMETAL_SIZE          0x08000000ULL

/* Timer Configs */
#define TIMER_TIME_US           1000
#define TIMER_INTERVAL          (TIME_US(TIMER_TIME_US))

/* Cache Architectural Details */
#define NUM_SETS                1024
#define NUM_WAYS                16
#define CACHE_LINE_SIZE_BYTES   64

#define SET_STRIDE_BYTES        (NUM_SETS*CACHE_LINE_SIZE_BYTES)

/* Benchmark-related Configurations */
#define NUM_CPUS                3

#define GENERIC_INTERF          0
#define SPECIFIC_INTERF         1
#define ENABLE_READS            0
#define ENABLE_WRITES           1
#define IVAC_CACHE              0
#define CIVAC_CACHE             0

#define MAX_INTERF_SETS         512

#if GENERIC_INTERF

#define INTERF_BUF_SIZE         0x100000
#define CPU_INTERF_BUF_SIZE (INTERF_BUF_SIZE/NUM_CPUS)

volatile uint64_t cpu_interf_buf[NUM_CPUS][CPU_INTERF_BUF_SIZE/sizeof(uint64_t)]  __attribute__((aligned(INTERF_BUF_SIZE)));

#endif

#if SPECIFIC_INTERF

#define CPU_INTERF_BUF_SIZE     (NUM_WAYS*SET_STRIDE_BYTES)
#define INTERF_BUF_SIZE         (NUM_CPUS*CPU_INTERF_BUF_SIZE)

volatile uint64_t cpu_interf_buf[NUM_CPUS][CPU_INTERF_BUF_SIZE / sizeof(uint64_t)] __attribute__((aligned(SET_STRIDE_BYTES)));

#endif

// Interference Target Sets
static const unsigned int interf_sets[512] = {
    835, 896, 832, 833, 505, 320, 852, 851,
    374, 423, 80, 79, 759, 321, 506, 640,
    85, 428, 369, 422, 362, 448, 155, 843,
    389, 503, 834, 384, 372, 322, 365, 632,
    435, 375, 323, 507, 54, 368, 827, 180,
    361, 71, 156, 427, 426, 425, 373, 363,
    502, 220, 367, 86, 494, 154, 499, 249,
    72, 55, 504, 453, 513, 500, 431, 630,
    390, 95, 179, 111, 56, 633, 128, 433,
    366, 501, 364, 750, 256, 931, 436, 424,
    994, 112, 421, 509, 371, 227, 760, 511,
    495, 849, 850, 510, 387, 496, 749, 452,
    1015, 432, 887, 816, 32, 993, 73, 33,
    113, 888, 726, 497, 449, 508, 257, 172,
    828, 429, 250, 81, 817, 96, 430, 120,
    853, 796, 451, 97, 356, 457, 119, 498,
    459, 82, 248, 153, 396, 78, 482, 324,
    631, 454, 629, 419, 855, 388, 171, 514,
    930, 450, 905, 455, 938, 83, 420, 1016,
    836, 751, 343, 221, 512, 88, 714, 831,
    886, 941, 856, 839, 370, 521, 641, 483,
    939, 992, 434, 74, 706, 163, 130, 857,
    195, 727, 634, 906, 418, 725, 360, 378,
    397, 201, 134, 715, 441, 337, 877, 0,
    386, 36, 57, 122, 351, 840, 709, 84,
    69, 353, 476, 175, 114, 339, 528, 844,
    135, 995, 91, 354, 64, 936, 705, 192,
    458, 106, 94, 838, 937, 34, 357, 830,
    342, 603, 70, 87, 58, 940, 472, 758,
    352, 335, 327, 157, 178, 66, 923, 200,
    381, 48, 107, 325, 740, 829, 991, 924,
    960, 761, 443, 121, 140, 493, 797, 741,
    359, 392, 251, 947, 464, 837, 379, 904,
    340, 447, 408, 331, 65, 344, 542, 391,
    215, 377, 89, 133, 49, 707, 411, 35,
    807, 407, 338, 576, 928, 59, 748, 131,
    712, 768, 226, 211, 228, 473, 405, 934,
    878, 543, 927, 742, 624, 957, 166, 873,
    520, 958, 132, 225, 854, 864, 409, 541,
    93, 462, 165, 935, 956, 355, 621, 75,
    181, 801, 932, 889, 329, 173, 394, 882,
    176, 105, 413, 164, 29, 27, 933, 380,
    944, 625, 713, 841, 376, 100, 167, 752,
    218, 463, 627, 399, 214, 67, 922, 160,
    403, 710, 465, 461, 141, 848, 385, 177,
    525, 708, 442, 948, 996, 942, 393, 519,
    26, 527, 897, 326, 800, 76, 328, 711,
    209, 842, 334, 470, 920, 907, 929, 219,
    438, 92, 212, 37, 716, 440, 1, 623,
    467, 544, 53, 439, 358, 404, 150, 599,
    149, 874, 529, 481, 635, 951, 406, 383,
    139, 988, 872, 115, 925, 550, 642, 926,
    412, 350, 566, 28, 90, 1001, 880, 336,
    152, 151, 746, 523, 808, 921, 437, 883,
    879, 469, 959, 755, 230, 551, 77, 651,
    652, 620, 945, 885, 953, 446, 445, 1000,
    147, 788, 309, 890, 182, 989, 825, 62,
    184, 954, 881, 108, 908, 216, 626, 402,
    401, 798, 863, 803, 138, 492, 799, 809,
    109, 531, 532, 622, 810, 811, 349, 867,
    804, 946, 410, 981, 460, 475, 398, 117,
    292, 471, 967, 660, 818, 291, 63, 293,
    524, 595, 44, 50, 860, 223, 333, 900,
    955, 719, 129, 767, 456, 213, 892, 950
};
static volatile unsigned int interf_size = sizeof(interf_sets)/sizeof(interf_sets[0]);

/* UART Configs */
#define UART_LINE_MAX           32

spinlock_t print_lock = SPINLOCK_INITVAL;
spinlock_t cpu_ticket_lock = SPINLOCK_INITVAL;

unsigned int irq_count = 0;
unsigned int irq_en_uart = false;
unsigned int len = 0;
unsigned int arr[NUM_SETS];

volatile char uart_buff[UART_LINE_MAX];
volatile unsigned int uart_len = 0;
volatile unsigned int config_done = false;

char* strnchr(const char* s, size_t n, char c) {
    for (size_t i = 0; i < n; i++) {
        if (s[i] == c) {
            return (char*)s + i;
        }
    }
    return NULL;
}

// Control Reg bits
#define EN_pos      0
#define CLR_pos     1

unsigned int *ctrl       = (unsigned int*)(0x80020000);

// ************* IP Functions **************** //
void set_ip(uint8_t en) {
    if (en) {
        //printf("IP Enabled!\n");
        *ctrl |= (1 << EN_pos); // Enable IP
    }
    else { 
        *ctrl &= ~(1 << EN_pos); // Disable IP
        //printf("IP Disabled!\n");
    }

    // Ensure all reads complete
    asm volatile("dsb sy");
}

void clear_ip(uint8_t en) {
    if (en) {
        //printf("IP Cleared!\n");
        *ctrl |= (1 << CLR_pos); // Clear IP
    }
    else { 
        *ctrl &= ~(1 << CLR_pos); // Free IP Clear
        //printf("IP Uncleared!\n");
    }

    // Ensure all reads complete
    asm volatile("dsb sy");
}

void invalidateCache(void *address) {
    asm volatile (
        "dc ivac, %[addr]\n"  // Invalidate the data cache at address
        "dsb sy\n"            // Data Synchronization Barrier
        :                    // Output operands (none)
        : [addr] "r" (address)  // Input operands
        : "memory"            // Clobbered registers
    );
}

void invaliInstCache(void *address) {
    asm volatile (
        "ic ivau, %[addr]\n"  // Invalidate the instruction cache at address
        "dsb ish\n"            // Data Synchronization Barrier
        "isb sy\n"            // Instruction Synchronization Barrier
        :                    // Output operands (none)
        : [addr] "r" (address)  // Input operands
        : "memory"            // Clobbered registers
    );
}

void invalidate_all_instruction_cache() {
    asm volatile (
        "ic iallu\n"
        "dsb sy\n"
        "isb\n"
    );
}

void invalidate_and_clean_cache(void *address) {
    asm volatile(
        "dc civac, %0"
        :
        : "r"(address)
        : "memory"
    );
}


// CL 0
unsigned int *ptr   = (unsigned int*)(0x40000000);
unsigned int *ptr1  = (unsigned int*)(0x40000004);
unsigned int *ptr2  = (unsigned int*)(0x40000008);
unsigned int *ptr3  = (unsigned int*)(0x4000000C);
unsigned int *ptr4  = (unsigned int*)(0x40000010);
unsigned int *ptr5  = (unsigned int*)(0x40000014);
unsigned int *ptr6  = (unsigned int*)(0x40000018);
unsigned int *ptr7  = (unsigned int*)(0x4000001C);
unsigned int *ptr8  = (unsigned int*)(0x40000020);
unsigned int *ptr9  = (unsigned int*)(0x40000024);
unsigned int *ptr10 = (unsigned int*)(0x40000028);
unsigned int *ptr11 = (unsigned int*)(0x4000002C);
unsigned int *ptr12 = (unsigned int*)(0x40000030);
unsigned int *ptr13 = (unsigned int*)(0x40000034);
unsigned int *ptr14 = (unsigned int*)(0x40000038);
unsigned int *ptr15 = (unsigned int*)(0x4000003C);
// CL 1
unsigned int *ptr_1_0  = (unsigned int*)(0x40000000+0x40);
unsigned int *ptr_1_1  = (unsigned int*)(0x40000004+0x40);
unsigned int *ptr_1_2  = (unsigned int*)(0x40000008+0x40);
unsigned int *ptr_1_3  = (unsigned int*)(0x4000000C+0x40);
unsigned int *ptr_1_4  = (unsigned int*)(0x40000010+0x40);
unsigned int *ptr_1_5  = (unsigned int*)(0x40000014+0x40);
unsigned int *ptr_1_6  = (unsigned int*)(0x40000018+0x40);
unsigned int *ptr_1_7  = (unsigned int*)(0x4000001C+0x40);
unsigned int *ptr_1_8  = (unsigned int*)(0x40000020+0x40);
unsigned int *ptr_1_9  = (unsigned int*)(0x40000024+0x40);
unsigned int *ptr_1_10 = (unsigned int*)(0x40000028+0x40);
unsigned int *ptr_1_11 = (unsigned int*)(0x4000002C+0x40);
unsigned int *ptr_1_12 = (unsigned int*)(0x40000030+0x40);
unsigned int *ptr_1_13 = (unsigned int*)(0x40000034+0x40);
unsigned int *ptr_1_14 = (unsigned int*)(0x40000038+0x40);
unsigned int *ptr_1_15 = (unsigned int*)(0x4000003C+0x40);

unsigned int *ptr8b  = (unsigned int*)(0x40000100);
unsigned int *ptr9b  = (unsigned int*)(0x40000104);
unsigned int *ptr10b = (unsigned int*)(0x40000108);
unsigned int *ptr11b = (unsigned int*)(0x4000010C);
unsigned int *ptr12b = (unsigned int*)(0x40000110);
unsigned int *ptr13b = (unsigned int*)(0x40000114);
unsigned int *ptr14b = (unsigned int*)(0x40000118);
unsigned int *ptr15b = (unsigned int*)(0x4000011C);

void invalidate_range(void *base, uint32_t size) {
    uintptr_t addr = (uintptr_t)base;

    for (uint32_t off = 0; off < size; off += CACHE_LINE_SIZE_BYTES) {
        invalidateCache((void *)(addr + off));
    }

    asm volatile("dsb sy" ::: "memory");
}

void print_sets(uint32_t *ptr, unsigned int num_sets) {
    printf("set_id,count_num\n");
    for (unsigned int i = 0; i < num_sets; i++) {
        printf("%u,%u\n", i, ptr[i]);
    }
}

void access_sets(unsigned int *set_arr, unsigned int arr_len) {
    for (unsigned int i=0; i<arr_len; i++) {
        unsigned int *ptr = (unsigned int *)(BAREMETAL_BASE + set_arr[i]*CACHE_LINE_SIZE_BYTES);
        invalidateCache(ptr);
        uint32_t temp = *ptr;
    }

    // Ensure all reads complete
    asm volatile("dsb sy");
}

static inline size_t ways_for_core(size_t core_id)
{
    size_t base = NUM_WAYS / NUM_CPUS;
    size_t rem  = NUM_WAYS % NUM_CPUS;

    return base + (core_id < rem ? 1 : 0);
}

static inline size_t first_way_for_core(size_t core_id)
{
    size_t base = NUM_WAYS / NUM_CPUS;
    size_t rem  = NUM_WAYS % NUM_CPUS;

    return core_id * base + (core_id < rem ? core_id : rem);
}

void timer_handler(){
    //printf("cpu%d: %s\n", get_cpuid(), __func__);
    //sprintf(shmem_buff, "%d", irq_count);
    // Touch certain defined sets (x10)
    for (int i=0; i<10; i++) {
        access_sets(arr, len);
    }
    irq_count++;
    //if (irq_count >= 15) set_ip(0);
    //else timer_set(TIMER_INTERVAL);
    timer_set(TIMER_INTERVAL);
}

int parse_int(const char *s, unsigned int *out) {
    unsigned int val = 0;
    if (s == NULL || *s == '\0') {
        return -1;
    }

    while (*s) {
        if (*s < '0' || *s > '9') {
            return -1;
        }

        val = val*10 + (*s - '0');
        s++;
    }

    *out = val;
    return 0;
}

void uart_rx_handler(){
    
    char c = uart_getchar();

    if (c == '\n' || c == '\r') {
        uart_buff[uart_len] = '\0';
        unsigned int new_size;
        if (parse_int((const char *)uart_buff, &new_size) == 0 && new_size <= MAX_INTERF_SETS) {
            interf_size = new_size;
            config_done = true;
            printf("New interf size: %u\n", interf_size);
        } else {
            printf("Invalid interf size\n");
        }

        uart_len = 0;
        uart_clear_rxirq();
        return;
    }

    if (uart_len < UART_LINE_MAX - 1) {
        uart_buff[uart_len++] = c;
    }
    else {
        uart_len = 0;
    }

    uart_clear_rxirq();
}

void main(void){

    static volatile bool master_done = false;

    if(cpu_is_master()){
        spin_lock(&print_lock);
        printf("\nInterference Baremetal\n");
        spin_unlock(&print_lock);

        // Config UART
        irq_set_handler(UART_IRQ_ID, uart_rx_handler);
        uart_enable_rxirq();
        irq_enable(UART_IRQ_ID);
        irq_set_prio(UART_IRQ_ID, IRQ_MAX_PRIO); 

        master_done = true;
    }

    while(!master_done);

    static volatile size_t buf_index_ticket = 0;
    size_t buf_index;

    // Interference-related Configurations
    spin_lock(&cpu_ticket_lock);
    buf_index = buf_index_ticket;
    buf_index_ticket += 1;
    spin_unlock(&cpu_ticket_lock);

    if(buf_index >= NUM_CPUS) return;

    const size_t bufid = buf_index;
    const size_t range = CPU_INTERF_BUF_SIZE/sizeof(uint64_t);
    const size_t stride = CACHE_LINE_SIZE_BYTES/sizeof(uint64_t);
    const size_t base = 0;
    const size_t first_way = first_way_for_core(bufid);
    const size_t num_ways = ways_for_core(bufid);
    
    while(1) {
        // Generic Cache Interference
        #if(GENERIC_INTERF)
            #if(ENABLE_WRITES)
                for(size_t i = base; i < (base+range); i += stride) {
                    cpu_interf_buf[bufid][i] = i;
                }
            #endif

            #if(ENABLE_READS)
                for(size_t i = base; i < (base+range); i += stride) {
                    (void)cpu_interf_buf[bufid][i];
                }
            #endif

            #if(IVAC_CACHE)
                for(size_t i = base; i < (base+range); i += stride) {
                    invalidateCache((uint64_t)&cpu_interf_buf[bufid][i]);
                }
            #endif

            #if(CIVAC_CACHE)
                for(size_t i = base; i < (base+range); i += stride) {
                    invalidate_and_clean_cache((uint64_t)&cpu_interf_buf[bufid][i]);
            }
            #endif
        #endif
        
        #if(SPECIFIC_INTERF)

            unsigned int active_sets = interf_size;

            #if(ENABLE_WRITES)
                for(size_t set = 0; set < active_sets; set++) {
                    size_t target_set = interf_sets[set];
                    if (target_set >= NUM_SETS) {
                        continue;
                    }

                    for (size_t way = first_way; way < (first_way+num_ways); way++) {
                        size_t i = (target_set + way * NUM_SETS) * stride;
                        if (i >= range) {
                            continue;
                        }
                    
                        cpu_interf_buf[bufid][i] = i;
                    }
                }
            #endif

            #if(ENABLE_READS)
                for(size_t set = 0; set < active_sets; set++) {
                    size_t target_set = interf_sets[set];
                    if (target_set >= NUM_SETS) {
                        continue;
                    }

                    for (size_t way = first_way; way < (first_way+num_ways); way++) {
                        size_t i = (target_set + way * NUM_SETS) * stride;
                        if (i >= range) {
                            continue;
                        }
                    
                        (void)cpu_interf_buf[bufid][i];
                    }
                }
            #endif

            #if(IVAC_CACHE)
                for(size_t set = 0; set < active_sets; set++) {
                    size_t target_set = interf_sets[set];
                    if (target_set >= NUM_SETS) {
                        continue;
                    }

                    for (size_t way = first_way; way < (first_way+num_ways); way++) {
                        size_t i = (target_set + way * NUM_SETS) * stride;
                        if (i >= range) {
                            continue;
                        }
                    
                        invalidateCache((uint64_t)&cpu_interf_buf[bufid][i]);
                    }
                }
            #endif

            #if(CIVAC_CACHE)
                for(size_t set = 0; set < active_sets; set++) {
                    size_t target_set = interf_sets[set];
                    if (target_set >= NUM_SETS) {
                        continue;
                    }

                    for (size_t way = first_way; way < (first_way+num_ways); way++) {
                        size_t i = (target_set + way * NUM_SETS) * stride;
                        if (i >= range) {
                            continue;
                        }
                    
                        invalidate_and_clean_cache((uint64_t)&cpu_interf_buf[bufid][i]);
                    }
                }
            #endif
        #endif

        //wfi();
    }   
}