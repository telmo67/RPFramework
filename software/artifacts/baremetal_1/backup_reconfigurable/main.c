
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

/* Benchmark-related Configurations */
#define NUM_CPUS                3
#define INTERF_BUF_SIZE         0x100000
#define ENABLE_READS            0
#define ENABLE_WRITES           1
#define IVAC_CACHE              0
#define CIVAC_CACHE             0

#define CPU_INTERF_BUF_SIZE (INTERF_BUF_SIZE/NUM_CPUS)
volatile uint64_t cpu_interf_buf[NUM_CPUS][CPU_INTERF_BUF_SIZE/sizeof(uint64_t)]  __attribute__((aligned(INTERF_BUF_SIZE)));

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
volatile unsigned int nl = 0;
volatile unsigned int config_done = false;
volatile unsigned int attack_configured = false;
volatile unsigned int gen_interf = false;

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

void uart_rx_handler(){
    
    char c = uart_getchar();

    if (c == '\r') {
        uart_clear_rxirq();
        return;
    }

    if (c == '\n') {
         if (uart_len < UART_LINE_MAX) {
            uart_buff[uart_len] = '\0';
        } else {
            uart_buff[UART_LINE_MAX - 1] = '\0';
        }
        
        if (++nl % 2) {
            if (uart_len < UART_LINE_MAX - 1) {
                uart_len++;
                config_done = false;
            } else {
                uart_len = 0;
                nl = 0;
                config_done = false;
            }
        }
        else {
            config_done = true;
            nl = 0;
            uart_len = 0;
        }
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

void build_attack_set_array(unsigned int num_sets, unsigned int first_set) {
    if (num_sets > NUM_SETS) {
        printf("Invalid Number of Sets: %u\n", num_sets);
        return;
    }

    if (num_sets == 0) {
        gen_interf = true;
    }
    else {
        gen_interf = false;
    }

    if (first_set >= NUM_SETS) {
        printf("Invalid first set: %u\n", first_set);
        return;
    }

    if ((first_set + num_sets) > NUM_SETS) {
        printf("Invalid range: %u sets from %u exceeds %u sets\n", num_sets, first_set, NUM_SETS);
        return;
    }

    len = num_sets;
    attack_configured = true;
    printf("Interference Baremetal configured successfully!\n");
}

void main(void){

    static volatile bool master_done = false;

    if(cpu_is_master()){
        spin_lock(&print_lock);
        printf("\nConfigurable Interference Baremetal\n");
        spin_unlock(&print_lock);

        // Enable IP
        //set_ip(1); 

        // Config Timer
        //irq_set_handler(TIMER_IRQ_ID, timer_handler);
        
        //timer_set(TIMER_INTERVAL);
        //irq_enable(TIMER_IRQ_ID);
        //irq_set_prio(TIMER_IRQ_ID, IRQ_MAX_PRIO);

        //len = 512;
        //for (int i=0; i<len; i++) {
        //    arr[i] = i;
        //}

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

    unsigned int num_sets = 0;
    unsigned int first_set = 0;

    const size_t bufid = buf_index;
    const size_t range = CPU_INTERF_BUF_SIZE/sizeof(uint64_t);
    const size_t stride = CACHE_LINE_SIZE_BYTES/sizeof(uint64_t);
    const size_t base = 0;
    
    while(1) {
        if (config_done && cpu_is_master()) {
            char buff[UART_LINE_MAX];
            
            config_done = false;
            memcpy(buff, uart_buff, UART_LINE_MAX);
            buff[UART_LINE_MAX - 1] = '\0';
            memset((void *)uart_buff, 0, UART_LINE_MAX);

            char *num_sets_str = buff;
            char *first_set_str = buff + strlen(buff) + 1;

            if (parse_int(num_sets_str, &num_sets) != 0) {
                printf("Invalid UART number of sets: '%s'\n", num_sets_str);
                continue;
            }
            if (parse_int(first_set_str, &first_set) != 0) {
                printf("Invalid UART first set number: '%s'\n", first_set_str);
                continue;
            }

            printf("Received %u number of sets from %u\n", num_sets, first_set);
            build_attack_set_array(num_sets, first_set);
        }

        if (attack_configured) {
            if (gen_interf) {
                // Generic Cache Interference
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
            }
            else {
                // Localized Cache Interference         
                #if(ENABLE_WRITES)
                    for (size_t set = first_set; set < first_set + num_sets; set++) {
                        for (size_t way = 0; way < NUM_WAYS; way++) {
                            size_t i = (set + way*NUM_SETS)*stride;
                            cpu_interf_buf[bufid][i] = i;
                        }
                    }
                #endif

                #if(ENABLE_READS)
                    for (size_t set = first_set; set < first_set + num_sets; set++) {
                        for (size_t way = 0; way < NUM_WAYS; way++) {
                            size_t i = (set + way*NUM_SETS)*stride;
                            (void)cpu_interf_buf[bufid][i];
                        }
                    }
                #endif

                #if(IVAC_CACHE)
                    for (size_t set = first_set; set < first_set + num_sets; set++) {
                        for (size_t way = 0; way < NUM_WAYS; way++) {
                            size_t i = (set + way*NUM_SETS)*stride;
                            invalidateCache((uint64_t)&cpu_interf_buf[bufid][i]);
                        }
                    }
                #endif

                #if(CIVAC_CACHE)
                    for (size_t set = first_set; set < first_set + num_sets; set++) {
                        for (size_t way = 0; way < NUM_WAYS; way++) {
                            size_t i = (set + way*NUM_SETS)*stride;
                            invalidate_and_clean_cache((uint64_t)&cpu_interf_buf[bufid][i]);
                        }
                    }
                #endif
            }
        }
    }    
}