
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
#define TIMER_TIME_US           1000
#define TIMER_INTERVAL          (TIME_US(TIMER_TIME_US))

/* Cache Architectural Details */
#define NUM_SETS                1024
#define NUM_WAYS                16
#define CACHE_LINE_SIZE_BYTES   64

#define SET_STRIDE_BYTES        (NUM_SETS*CACHE_LINE_SIZE_BYTES)

/* Benchmark-related Configurations */
#define NUM_CPUS                1
#define INTERF_BUF_SIZE         0x100000
#define NUM_RUNS                1000

volatile uint64_t cache_buf[INTERF_BUF_SIZE/sizeof(uint64_t)]  __attribute__((aligned(INTERF_BUF_SIZE)));

volatile uint8_t timer_flag = 0;

spinlock_t print_lock = SPINLOCK_INITVAL;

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
    asm volatile("dsb sy" ::: "memory");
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
    asm volatile("dsb sy" ::: "memory");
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
    timer_set(TIMER_INTERVAL);
}

void inline prime_cache() {
    size_t range = INTERF_BUF_SIZE/sizeof(uint64_t);
    size_t stride = CACHE_LINE_SIZE_BYTES/sizeof(uint64_t);
    for (size_t i=0; i<range; i+=stride) {
        cache_buf[i] = 1;
    }

    asm volatile("dsb sy" ::: "memory");
}

void inline probe_cache() {
    size_t range = INTERF_BUF_SIZE/sizeof(uint64_t);
    size_t stride = CACHE_LINE_SIZE_BYTES/sizeof(uint64_t);
    for (size_t i=0; i<range; i+=stride) {
        (void *)cache_buf[i];
    }

    asm volatile("dsb sy" ::: "memory");
}

void main(void) {

    static volatile bool master_done = false;

    if(cpu_is_master()){
        spin_lock(&print_lock);
        printf("\nSpy Baremetal\n");
        spin_unlock(&print_lock);

        master_done = true;
    }

    while(!master_done);

    uint64_t times[NUM_RUNS] = {0};

    // Config Timer
    irq_set_handler(TIMER_IRQ_ID, timer_handler);    
    timer_set(TIMER_INTERVAL);
    irq_enable(TIMER_IRQ_ID);
    irq_set_prio(TIMER_IRQ_ID, IRQ_MAX_PRIO);

    prime_cache();

    // Enable IP
    set_ip(1);
    
    for (uint32_t i=0; i<NUM_RUNS; i++) {   
        while(!timer_flag);
        timer_flag = 0;

        uint64_t start = timer_get();
        prime_cache();
        uint64_t end = timer_get();

        times[i] = end - start;
    }

    // Disable IP
    set_ip(0);

    uint8_t secret = 0;

    spin_lock(&print_lock);
    for (int i=0; i<NUM_RUNS; i++) {
        printf("(%u, %llu)\n", secret, times[i]);
    }
    spin_unlock(&print_lock);
    
    while (1) {
        wfi();
    }
}