#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <errno.h>
#include <stdint.h>
#include <string.h>

#include "memprof_ip_regs.h"

#define ALIGN_TO_4096(x)        (((x) + 4095) / 4096) * 4096
#define LINUX_MEM_BASE          0x00200000ULL      
#define LINUX_MEM_SIZE          0x40000000ULL

#define NUM_SETS                1024
#define NUM_WAYS                16
#define CACHE_LINE_SIZE_BYTES   64
#define COUNTER_SIZE_BYTES      4

#define DATA_MEM_BASE           0x40000000ULL      
#define DATA_MEM_SIZE_BYTES     0x1000ULL

static inline void config_ip(memprof_ip_regs_t *memprof, uint8_t en) {
    memprof->ctrl = (memprof->ctrl & ~EN_mask)
              | (en << EN_pos);
}

static volatile uint32_t sink;

void access_sets(volatile uint32_t *ptr, uint32_t *set_arr, uint32_t arr_len) {
    for (uint32_t i = 0; i < arr_len; i++) {
        uint32_t set = set_arr[i];

        volatile uint32_t *addr =
            (volatile uint32_t *)((volatile uint8_t *)ptr +
                                  set * CACHE_LINE_SIZE_BYTES);

        sink ^= *addr;
    }

    asm volatile("dsb sy" ::: "memory");
}

static void print_ip_data(uint32_t *data) {
    printf("set_id,count_num\n");
    for (uint32_t i = 0; i < DATA_MEM_SIZE_BYTES/COUNTER_SIZE_BYTES; i++) {
        printf("%u,%u\n", i, data[i]);
    }
}

static int save_ip_data(volatile uint32_t *data, const char *filename) {
    FILE *fp = fopen(filename, "w");
    if (!fp) {
        perror("fopen");
        return -1;
    }

    fprintf(fp, "set_id,count_num\n");

    for (uint32_t i = 0; i < DATA_MEM_SIZE_BYTES / COUNTER_SIZE_BYTES; i++) {
        fprintf(fp, "%u,%u\n", i, data[i]);
    }

    fclose(fp);
    return 0;
}

int main(int argc,char *argv[]) {

    memprof_ip_regs_t *memprof;
    //uint32_t *mem;
    uint32_t *data;

    // Open /dev/mem to access non-cacheable physical memory
    int mem_fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (mem_fd == -1) {
        perror("Error opening /dev/mem");
        exit(1);
    }

    // Open /dev/mem to access non-cacheable physical memory
    int c_mem_fd = open("/dev/mem", O_RDWR);
    if (mem_fd == -1) {
        perror("Error opening /dev/mem");
        exit(1);
    }

    // Map IP physical memory into user space
    memprof = (struct memprof_ip_regs*) mmap( NULL, 
                                      (sizeof(struct memprof_ip_regs)), 
                                      PROT_READ | PROT_WRITE, 
                                      MAP_SHARED, 
                                      mem_fd, 
                                      IP_BASE);

    if (memprof == MAP_FAILED) {
        perror("mmap() failed");
        close(mem_fd);
        exit(1);
    }

    // Map Linux physical memory into user space
    /*mem = (uint32_t*) mmap( NULL, 
                        ALIGN_TO_4096(NUM_SETS*CACHE_LINE_SIZE_BYTES), 
                        PROT_READ | PROT_WRITE, 
                        MAP_SHARED, 
                        c_mem_fd, 
                        LINUX_MEM_BASE);

    if (mem == MAP_FAILED) {
        perror("mmap() failed");
        munmap(memprof, ALIGN_TO_4096(sizeof(memprof_ip_regs_t)));
        close(mem_fd);
        exit(1);
    }*/

    // Map Data physical memory into user space
    data = (uint32_t*) mmap( NULL, 
                        ALIGN_TO_4096(DATA_MEM_SIZE_BYTES), 
                        PROT_READ | PROT_WRITE, 
                        MAP_SHARED, 
                        mem_fd, 
                        DATA_MEM_BASE);

    if (data == MAP_FAILED) {
        perror("mmap() failed");
        //munmap(mem, ALIGN_TO_4096(NUM_SETS*COUNTER_SIZE_BYTES));
        munmap(memprof, ALIGN_TO_4096(sizeof(memprof_ip_regs_t)));
        close(mem_fd);
        exit(1);
    }
    // Fill array of selected sets
    uint32_t len = 512;
    uint32_t arr[512];
    for (int i=0; i<len; i++) {
        arr[i] = i;
    } 
    // Enable IP
    config_ip(memprof, 1);
    // Access certain sets  
    for (int i=0; i<1000; i++) {
        //access_sets(mem, arr, len);
    }
    // Disable IP
    config_ip(memprof, 0);
    // Print Data
    print_ip_data(data);
    // Save Data
    save_ip_data(data, "syntetic_linux_1000_cache_heatmap.csv");
    // Unmap memory and close /dev/mem
    //munmap(mem, ALIGN_TO_4096(NUM_SETS*CACHE_LINE_SIZE_BYTES));
    munmap(memprof, ALIGN_TO_4096(sizeof(memprof_ip_regs_t)));
    munmap(data, ALIGN_TO_4096(DATA_MEM_SIZE_BYTES));
    close(mem_fd);
    close(c_mem_fd);
}