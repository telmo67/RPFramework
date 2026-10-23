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

#include "bfx_ip_regs.h"

#define IP_BASE     0x80010000U
#define ALIGN_TO_4096(x)      (((x) + 4095) / 4096) * 4096

static void print_usage(void) {
    printf("*******************************************************************\n");
    printf("Usage:\n");
    printf("  ./config_const <en> [func]\n\n");

    printf("<en>:\n");
    printf("  en   -> Enable the IP (requires <func>)\n");
    printf("  dis  -> Disable the IP (no <func> needed)\n\n");

    printf("[func] (required only if <en> = en):\n");
    printf("  read_snoop      -> Perform constant read snoops\n");
    printf("  write_snoop     -> Perform constant write snoops\n");
    printf("  read_no_snoop   -> Perform constant read operations\n");
    printf("  write_no_snoop  -> Perform constant write operations\n");

    printf("*******************************************************************\n");
}

static inline void config_ip(bfx_ip_regs_t *bfx, uint8_t en, uint8_t func) {
    bfx->ctrl = (bfx->ctrl & ~(EN_mask | FUNC_mask))
              | (en << EN_pos)
              | (func << FUNC_pos);
}

int main(int argc,char *argv[]) {

    if (argc < 2) {
        print_usage();
        exit(1);
    }

    bfx_ip_regs_t *bfx;

    // Open /dev/mem to access physical memory
    int mem_fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (mem_fd == -1) {
        perror("Error opening /dev/mem");
        exit(1);
    }
    // Map physical memory into user space
    bfx = (bfx_ip_regs_t*) mmap( NULL, 
                                      (sizeof(bfx_ip_regs_t)), 
                                      PROT_READ | PROT_WRITE, 
                                      MAP_SHARED, 
                                      mem_fd, 
                                      IP_BASE);

    if (bfx == MAP_FAILED) {
        perror("mmap() failed");
        close(mem_fd);
        exit(1);
    }

    if (strcmp(argv[1], "en") == 0) {
        if (argc < 3) {
            print_usage();
            munmap(bfx, ALIGN_TO_4096(sizeof(bfx_ip_regs_t)));
            close(mem_fd);
            exit(1);
        }
        else {
            if (strcmp(argv[2], "read_snoop") == 0) {
                config_ip(bfx, 1, 1);
            }
            else if (strcmp(argv[2], "write_snoop") == 0) {
                config_ip(bfx, 1, 2);
            }
            else if (strcmp(argv[2], "read_no_snoop") == 0) {
                config_ip(bfx, 1, 3);
            }
            else if (strcmp(argv[2], "write_no_snoop") == 0) {
                config_ip(bfx, 1, 4);
            }
            else {
                print_usage();
                munmap(bfx, ALIGN_TO_4096(sizeof(bfx_ip_regs_t)));
                close(mem_fd);
                exit(1);
            }
        }
    }
    else if (strcmp(argv[1], "dis") == 0) {
        config_ip(bfx, 0, 0); 
    }
    else {
        print_usage();
        munmap(bfx, ALIGN_TO_4096(sizeof(bfx_ip_regs_t)));
        close(mem_fd);
        exit(1);
    }
    

    // Unmap memory and close /dev/mem
    munmap(bfx, ALIGN_TO_4096(sizeof(bfx_ip_regs_t)));
    close(mem_fd);
    return 0;
}