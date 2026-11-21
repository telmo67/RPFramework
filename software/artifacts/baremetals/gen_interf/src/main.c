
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

#define GENERIC_INTERF          1
#define SPECIFIC_INTERF         0
#define ENABLE_READS            0
#define ENABLE_WRITES           1
#define IVAC_CACHE              0
#define CIVAC_CACHE             0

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
static const unsigned int interf_sets[1024] = {
     111,  934,  214,  151,  336,  512,  800,  409,
      71,  384,  160,  730,  258,  249,  535,  979,
     861,  676,  782,  480,  732,  601,  622,  686,
     735,  490,  917,  180,  782,   75,  154,  224,
     381,   78,  686,  481, 1016,  660,  264,  661,
     897,  115, 1009,  821,  217,  833,  396,  946,
     683,  216,   50, 1005,  855,  439,  552,  742,
      29,  895,  259,   77,  756,  772,   24,  512,
     313,  947,  998,  304,  788,  832,   70, 1004,
     125,  413,  394,  562, 1023,  478,  576,  279,
     432,  586,  784, 1006,  997,  822,   61,   53,
     441,  503,  256,  599,  488,  793,  854,  493,
     220,  446,    3,  903,  138,   68,  381,   55,
     987,  782,  800,  622,  478,  349,  594,  853,
     771,  642,  767,  862,  204,    3,  535,  524,
     670,  365,  813,  181,  709,   38,  545,  899,
     241,  487,  444,  816,   58,  730,  835,  491,
     539,  564,  877,  206,  303,  153,  927,  695,
     837,  657,  213,  865,   54,   42,  286,  330,
     400,  420,   13,  440,  594,  302,  163,  538,
     148,  436,  925,  811,  569,  483,  439,  554,
     732,  938,  661, 1001,  613,  596,  787,  653,
     947,   88,  839,  382,  955,  134,  215,  501,
     665,  468,  175,  610,  554,  341,  374,  623,
     267,  310,  394,  797,  164,  949,  490,  339,
     479,  793,  340,  163,  281,   68,  287,  478,
     758,  318,  218,  988,  477,  518,  726,  238,
     280,  651,  517,  172,  491,  163,   91,  913,
     872,  284,  470,  628, 1003,  552,  872,  409,
     407,  331,  231,  960, 1011,  938,  285,   93,
     693,  245,  957,  166,  250,  712,  672,  185,
     921,  802,  179,  638,  354,  774,    1,  520,
     946,  695,  729,  603,  149, 1020,  547,  417,
     934,  801,  657,  193,  737,  747,    5,  983,
    1021,  819,  436,  610,  543,  748,  166, 1003,
    1022,  569,  612, 1019,  126,  369,  398,  680,
     441,  930,  253,  375,  232,   37,   63,  901,
     450,  798,  242,   39,  277,  944,  834,  446,
    1013,    1,  391,  435,  529,  972,  753,  517,
     686,  712,  729,  497,  745,  690,  122,  831,
     959,  556,  863,  977,  993, 1014,    7,  668,
     498,  690,  785,  501,  606,  409,  871,  347,
     844,  642,  838,  922,  947,  135,   37,  262,
     903,  848,  598, 1000,   56,  320,  285,  932,
     241,  141,  861,  479,  942,  338,  235,  419,
     208,  564,  978,  581,  774,  821,  373,  864,
     553,  577,  997,    2,   42, 1012,  908,  242,
     354,  138,  493,  205,  482,  694,  139,  429,
     783,  769,  474,  903,  757,  348,  981,  643,
     642,  331,  893,  719,  970,  717,  170,  196,
     365,  203,  744,  969,  435,  421,  955,  489,
     353,  559,  508,  720,  586,  961,  163,  884,
     421,  114,  283,  925,  518,   53,  444,  358,
     765,   89,  786,  924,  796,  402,   75,  414,
     164, 1001,   22,  607,  693,  330,  221,  267,
     193,  279,  424,  209,  270,    5,  608,  608,
      70,  555,  471,  268,  806,  225,  850,  938,
     919,  907,  503,  584,  834,   64,  773,  962,
     601,  634,  791,  530,  268,   44,  450,  835,
     339,  208,  920,  700,  263,  389,  104,  330,
    1018,  405,  218,  637,  797,  825,  531,  636,
     557,  844,  531,  119,   71,  613,    8,  238,
     670,  118,   54,  440,   33,  119,  975,  299,
     192,  553,   55,  667,  289,  658,  118,  962,
      39,  405,  259,  417,  998,  266,  856,  439,
     694,  101,  540,  679,  226,  266,  734,  491,
     105,  768,  616,  590,  213,  348,  241,  458,
     298,  390,  835,  771,  364,  977,  705, 1020,
     304,  567,  606,  609,  807,  311,  735,  975,
     164,  308,  720,  412,  317,  218,  629,  692,
     899,  466,   68,  603,  467,  448,  776,  805,
      62,  558,  230,  217,  639,  808,  493,   16,
     335,  783,  161,  257,  966,  851,  243,  326,
    1003,  851,   72,  405,  568,  671,  371,   85,
     935,  871,  785,  429,  612,  773,  401,  254,
     124,  431,  535,  999,  351,  412,  733,  328,
     213,  197,  647,  355,  542,  431,   80,  298,
     935,  377,  399,  204,  476,  897,  521,  657,
     318,   22,  905,  921,  472,    8,  632,  139,
     354,  536,  449,  417,  131,  575,  349,  781,
       7,  275,  628,  410,    6,  324,   58,  960,
     696,  591,  766,  900,  867,  473,  302,  847,
     319,  269,  767,  122,  400,  117,  802,  625,
      67,  712,  472,  378,   44,  167,  352,  226,
     871,  971, 1011,  689,  345,  278,  360,  123,
     128,  773,  423,  661,  212,  566,  631,  383,
     370,  406,  297,  800,  517,  604,  452,  353,
     801,    7,  974,  402,  505,  519,  325,  955,
     729,  481,  697,  194,  269,    2,  811,  303,
    1010,  433,  340,  608,  374,  773,  968,  892,
     435,  784,   66,  109,  220,  414,  586,   69,
     816,  920,  694,  887,    6,   65,  381,  278,
     933,  741,  586,   84,  603,  594,  285,  687,
     967,  736,  902,  702,  571,  103,  574,  415,
     359,  108,  648,  611,  394,  845,  517,   92,
      51,  279,  840,  386,  916,  794,  144,  491,
     302,  653,  958,   84,  960,  413,  175,  512,
     132,  662,  943,  730,  880,   59,  833,  801,
     224,  902,  145,  933,   80,  146,  748,   20,
     778,   21,   94,  628,   67,  469,  112,  785,
     251,  589,  522,   16,  315,  679,  368,  770,
      56,  894,  701,  787,  824,   24,  906,  904,
     573,  601,   30,  709,  433,  537,  379,  824,
     496,  796,  807,  489,  579,  688,  655,  586,
     675,  921,  891,  948,  163,  128,  498,  851,
     457,  577,   30,   95,  262,  639,  420,  787,
     971,  601,  490,  550,  551,  508,  971,    3,
    1016,  951,  376, 1003,  608,  640,  120,  590,
     586,  539,  729,  856,  234,  405,  895,  644,
     132,  175,  496,  644,    7,  223, 1000,  255,
     801,  477,  807,   61,  877,   42,  981,  433,
     278,  365, 1018,  388,  426,  890,   98,  534,
     787,  233,  632, 1003,  296,  260,  645,  899,
     375,  408,  366,  245,  242,  179,    5,  420,
     457,   43,  346,  567,  345,  988, 1018,  489,
     162,  864,  597,  397,  778,   79,  554,  967,
     648,  522,  788,  618,   28,  519,  358,  110,
     792, 1010,  583,  122,  197,  807,  552,  221,
     450,  882,  149,  422,   94,  849,  386,   66,
     901,  340,  811,  371,  450,  263,  962,  201,
     265,  769,  873, 1012,   55,  561,  399,  857,
      54,   28,   68,  815,  443,  718,  683,  117,
     898,  223,   37,  751,  572,  547,  590,  894,
     539,   43,  268,  533,  932,  831,  850,  386,
     762,  405,  497,  109,  315,   92,  382,  304,
     161,  484,  726,  467,  470,   50,  703,  153,
     685,   99,   40,  759,  542,  730,  574,  306,
     779, 1012,  126,   22,  192,  945,   20,  153
};
static const unsigned int interf_size = sizeof(interf_sets)/sizeof(interf_sets[0]);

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

        #if(GENERIC_INTERF)
            printf("\nGeneric Interference Baremetal\n");
        #endif

        #if(SPECIFIC_INTERF)
            printf("\nTargeted Interference Baremetal\n");
        #endif
        
        spin_unlock(&print_lock);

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
            #if(ENABLE_WRITES)
                for(size_t set = 0; set < interf_size; set++) {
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
                for(size_t set = 0; set < interf_size; set++) {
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
                for(size_t set = 0; set < interf_size; set++) {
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
                for(size_t set = 0; set < interf_size; set++) {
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