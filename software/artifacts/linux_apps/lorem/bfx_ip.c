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
#include "salt.h"
#include "vetted_code.h"

#define BUFFER_SIZE           2048
#define ALIGN_TO_4096(x)      (((x) + 4095) / 4096) * 4096

void bfx_data_offset(uint64_t offset){
     int mem_fd;
    struct bfx_ip_regs *bfx;
    unsigned int devil_base = 0x80010000;

    // Open /dev/mem to access physical memory
    mem_fd = open("/dev/mem", O_RDWR | O_SYNC);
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
                                      devil_base);

    if (bfx == MAP_FAILED) {
        perror("mmap() failed");
        close(mem_fd);
        exit(1);
    }

    bfx->Bfx_Read_Offset = offset;

    // Unmap memory and close /dev/mem
    munmap(bfx, ALIGN_TO_4096(sizeof(struct bfx_ip_regs)));
    close(mem_fd);
    return;
}

void bfx(char operation) {
    int mem_fd;
    struct bfx_ip_regs *bfx;
    unsigned int devil_base = 0x80010000;

    // Open /dev/mem to access physical memory
    mem_fd = open("/dev/mem", O_RDWR | O_SYNC);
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
                                      devil_base);

    if (bfx == MAP_FAILED) {
        perror("mmap() failed");
        close(mem_fd);
        exit(1);
    }

    switch(operation)
    {
    case BFX_SETUP:
      // bfx->ctrl = 0;

      bfx->PATTERN_SIZE = 4;  // 4 words

      bfx->PATTERN[0] = COMPILE_TIME_SALT_WORD0;
      bfx->PATTERN[1] = COMPILE_TIME_SALT_WORD1;
      bfx->PATTERN[2] = COMPILE_TIME_SALT_WORD2;
      bfx->PATTERN[3] = COMPILE_TIME_SALT_WORD3;

      bfx->l_araddr = 0x40000000;
      bfx->h_araddr = 0x08;

      bfx->arsnoop = MAKEINVALIDE;

      bfx->ctrl = (           0b00001 << CRRESP_pos) // Shared = 0, Dirty = 0, Data = 1 
                | ( CMD_BFX_SIGNATURE << CMD_pos)
                | (                 1 << MONEN_pos)     // Enable monitoring
                | (                 1 << EN_pos);       // Enable IP
      printf("BFX Enabled!\n");
      break;

    case BFX_WAIT_SETUP:
      // while (!(bfx->status & (1 << BFX_READY_pos)));
      break;

    case BFX_MONITOR_VETTED_CODE:
      // Repurpose base_addr to send the offset of the DATA_POOL relative to vetted_code base
      bfx->base_addr  = ((uint64_t) (&DATA_POOL)) & PAGE_MASK; 
      bfx->ctrl = (           0b00001 << CRRESP_pos) // Shared = 0, Dirty = 0, Data = 1 
                | ( CMD_BFX_MONITOR_VETTED_CODE << CMD_pos)
                | (                 1 << BFX_EN_pos)    // BFX Enable
                | (                 1 << EN_pos);       // Enable IP
      break;

    case BFX_BURN:
      bfx->ctrl = (           0b00001 << CRRESP_pos) // Shared = 0, Dirty = 0, Data = 1 
                | ( CMD_BFX_BURN      << CMD_pos)
                | (                 1 << EN_pos);       // Enable IP
      while (!(bfx->status & (1 << BFX_BURNED_pos)));
      break;
    
    case BFX_DISABLE:
      // bfx->ctrl = 0 could create a crash once we are disabling compeltely the
      // response to snoop requests. Current implementation does not support a
      // safe way to total disable the BFX IP. 
      bfx->ctrl = (1 << EN_pos); // backstabbing EN but no action performed (MISS)
      printf("BFX Disabled!\n");
      break;
      
    default:
      break;
    }

    // Unmap memory and close /dev/mem
    munmap(bfx, ALIGN_TO_4096(sizeof(struct bfx_ip_regs)));
    close(mem_fd);
}
