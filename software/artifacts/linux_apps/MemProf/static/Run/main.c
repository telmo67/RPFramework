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

#define ALIGN_TO_4096(x)      (((x) + 4095) / 4096) * 4096
#define DATA_MEM_BASE         0x40000000ULL      
#define DATA_MEM_SIZE_BYTES   0x1000ULL
#define COUNTER_SIZE_BYTES    4  

static void print_usage(void) {
    printf("*******************************************************************\n\n");
    printf("Usage:\n");
    printf("  ./memprof <action> [output_file]\n\n");

    printf("<action>:\n");
    printf("  en       -> Enable the IP\n");
    printf("  dis      -> Disable the IP\n");
    printf("  clear    -> Clear the IP's data\n");
    printf("  print    -> Print the IP's data\n");
    printf("  save     -> Save the IP's data to CSV\n\n");

    printf("Examples:\n");
    printf("  ./memprof print\n");
    printf("  ./memprof save counters.csv\n\n");

    printf("*******************************************************************\n");
}

static inline void config_ip(memprof_ip_regs_t *memprof, uint8_t en) {
    memprof->ctrl = (memprof->ctrl & ~EN_mask)
              | (en << EN_pos);
}

static inline void clear_ip_data(memprof_ip_regs_t *memprof, uint8_t clr) {
    memprof->ctrl = (memprof->ctrl & ~CLR_mask)
              | (clr << CLR_pos);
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

    if (argc < 2) {
        print_usage();
        exit(1);
    }

    memprof_ip_regs_t *memprof;

    // Open /dev/mem to access physical memory
    int mem_fd = open("/dev/mem", O_RDWR | O_SYNC);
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

    uint32_t *data;

    // Map Data physical memory into user space
    data = (uint32_t*) mmap( NULL, 
                        ALIGN_TO_4096(DATA_MEM_SIZE_BYTES), 
                        PROT_READ | PROT_WRITE, 
                        MAP_SHARED, 
                        mem_fd, 
                        DATA_MEM_BASE);

    if (data == MAP_FAILED) {
        perror("mmap() failed");
        munmap(memprof, ALIGN_TO_4096(sizeof(memprof_ip_regs_t)));
        close(mem_fd);
        exit(1);
    }

    int ret = 0;

    if (strcmp(argv[1], "en") == 0) {
        config_ip(memprof, 1);
    }
    else if (strcmp(argv[1], "dis") == 0) {
        config_ip(memprof, 0); 
    }
    else if (strcmp(argv[1], "clear") == 0) {
        clear_ip_data(memprof, 1);
        usleep(1);
        clear_ip_data(memprof, 0); 
    }
    else if (strcmp(argv[1], "print") == 0) {
        print_ip_data(data);
    }
    else if (strcmp(argv[1], "save") == 0) {
        char *filename = "memprof_data.csv";

        if (argc >= 3) {
            filename = argv[2];
        }

        ret = save_ip_data(data, filename);

        if (ret == 0) {
            printf("Saved data to %s\n", filename);
        }
        else {
            munmap(memprof, ALIGN_TO_4096(sizeof(memprof_ip_regs_t)));
            munmap(data, ALIGN_TO_4096(DATA_MEM_SIZE_BYTES));
            close(mem_fd);
            perror("Error saving data");
            exit(1);
        }
    }
    else {
        print_usage();
        munmap(memprof, ALIGN_TO_4096(sizeof(memprof_ip_regs_t)));
        munmap(data, ALIGN_TO_4096(DATA_MEM_SIZE_BYTES));
        close(mem_fd);
        exit(1);
    }

    // Unmap memory and close /dev/mem
    munmap(memprof, ALIGN_TO_4096(sizeof(struct memprof_ip_regs)));
    munmap(data, ALIGN_TO_4096(DATA_MEM_SIZE_BYTES));
    close(mem_fd);
}