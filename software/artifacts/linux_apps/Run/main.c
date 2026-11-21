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

static void print_usage(void) {
    printf("*******************************************************************\n\n");
    printf("Usage:\n");
    printf("  ./memprof <action>\n\n");

    printf("<action>:\n");
    printf("  en       -> Enable the IP\n");
    printf("  dis      -> Disable the IP\n");
    printf("  clear    -> Clear the IP's data\n");

    printf("Examples:\n");
    printf("  ./memprof en\n");
    printf("  ./memprof clear\n\n");

    printf("*******************************************************************\n");
}

static inline void config_ip(memprof_ip_regs_t *memprof, uint8_t en) {
    if (en)
        memprof->ctrl |= 1 << EN_pos;
    else 
        memprof->ctrl &= ~(1 << EN_pos);
}

static inline void clear_ip_data(memprof_ip_regs_t *memprof, uint8_t clr) {
    if (clr)
        memprof->ctrl |= 1 << CLR_pos;
    else 
        memprof->ctrl &= ~(1 << CLR_pos);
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
    else {
        print_usage();
        munmap(memprof, ALIGN_TO_4096(sizeof(memprof_ip_regs_t)));
        close(mem_fd);
        exit(1);
    }

    // Unmap memory and close /dev/mem
    munmap(memprof, ALIGN_TO_4096(sizeof(memprof_ip_regs_t)));
    close(mem_fd);
}