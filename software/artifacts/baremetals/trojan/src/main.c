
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

/* Cache Architectural Details */
#define NUM_SETS                1024
#define NUM_WAYS                16
#define CACHE_LINE_SIZE_BYTES   64

#define SET_STRIDE_BYTES        (NUM_SETS*CACHE_LINE_SIZE_BYTES)

/* Guest Configs */
#define BAREMETAL_BASE          0x20000000ULL
#define BAREMETAL_SIZE          0x08000000ULL

/* Timer Configs */
#define TIMER_OFFSET_US         500
#define TIMER_PERIOD_US         1000

#define TIMER_OFFSET            (TIME_US(TIMER_OFFSET_US))
#define TIMER_PERIOD            (TIME_US(TIMER_PERIOD_US))

/* Benchmark-related Configurations */
#define NUM_CPUS                1
#define INTERF_BUF_SIZE         0x100000
#define NUM_RUNS                1000

volatile uint64_t cache_buf[INTERF_BUF_SIZE/sizeof(uint64_t)]  __attribute__((aligned(INTERF_BUF_SIZE)));

/* Trojan access patterns*/
#define SINGLE                  0
#define FULL                    1
#define SECRET_SETS             512

volatile uint8_t timer_flag = 0;

spinlock_t print_lock = SPINLOCK_INITVAL;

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

void invalidate_range(void *base, uint32_t size) {
    uintptr_t addr = (uintptr_t)base;

    for (uint32_t off = 0; off < size; off += CACHE_LINE_SIZE_BYTES) {
        invalidateCache((void *)(addr + off));
    }

    asm volatile("dsb sy" ::: "memory");
}

void timer_handler() {
    // Set flag
    timer_flag = 1;
    timer_set(TIMER_PERIOD);
}

void inline hit_sets(uint32_t num_sets) {
    size_t line_stride = CACHE_LINE_SIZE_BYTES/sizeof(uint64_t);
    size_t set_stride = SET_STRIDE_BYTES/sizeof(uint64_t);
    
    #if SINGLE 
        uint32_t num_ways = 1;  
    #endif

    #if FULL 
        uint32_t num_ways = NUM_WAYS;  
    #endif

    for (size_t set = 0; set < num_sets; set++) {
        for (size_t way = 0; way < num_ways; way++) {
            cache_buf[set*line_stride + way*set_stride] = 0;
        }
    }
}

void main(void) {

    static volatile bool master_done = false;

    if(cpu_is_master()){
        spin_lock(&print_lock);
        printf("\nTrojan Baremetal\n");
        spin_unlock(&print_lock);

        master_done = true;
    }

    while(!master_done);

    // Config Timer
    irq_set_handler(TIMER_IRQ_ID, timer_handler);    
    timer_set(TIMER_OFFSET);
    irq_enable(TIMER_IRQ_ID);
    irq_set_prio(TIMER_IRQ_ID, IRQ_MAX_PRIO);
    
    while(!timer_flag);
    timer_flag = 0;

    for (uint32_t i=0; i<NUM_RUNS; i++) {
        hit_sets(SECRET_SETS);
        while(!timer_flag);
        timer_flag = 0;
    }
    
    while (1) {
        wfi();
    }
}