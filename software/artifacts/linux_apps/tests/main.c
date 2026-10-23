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

int main() {

    bfx_ip_regs_t *bfx;

    // Open /dev/mem to access physical memory
    int mem_fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (mem_fd == -1) {
        perror("Error opening /dev/mem");
        exit(1);
    }
    // Map physical memory into user space
    bfx = (struct bfx_ip_regs*) mmap( NULL, 
                                      (sizeof(struct bfx_ip_regs)), 
                                      PROT_READ | PROT_WRITE, 
                                      MAP_SHARED, 
                                      mem_fd, 
                                      IP_BASE);

    if (bfx == MAP_FAILED) {
        perror("mmap() failed");
        close(mem_fd);
        exit(1);
    }

    // Activate the BFX_IP
    bfx->ctrl |= (1 << EN_pos); 
    // Wait
    for (int i=0; i<10000000; i++);
    // Disable the BFX_IP
    //bfx->ctrl &= ~(1 << EN_pos);

    // Unmap memory and close /dev/mem
    munmap(bfx, ALIGN_TO_4096(sizeof(struct bfx_ip_regs)));
    close(mem_fd);

}