#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/mman.h>
#include <stdint.h> 

#include "find_pa.h"
#include "vetted_code.h"
#include "devil_ip_regs.h"

#define ALIGN_TO_4096(x) (((x) + 4095) / 4096) * 4096

void configure_BFX_IP(char en) {
    int mem_fd;
    struct devil_ip_regs *devil_ip;
    unsigned int devil_base = 0x80010000;

    // Open /dev/mem to access physical memory
    mem_fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (mem_fd == -1) {
        perror("Error opening /dev/mem");
        exit(1);
    }
    // Map physical memory into user space
    devil_ip = (struct devil_ip_regs *)mmap(NULL, ALIGN_TO_4096(sizeof(struct devil_ip_regs)), PROT_READ | PROT_WRITE, MAP_SHARED, mem_fd, devil_base);
    if (devil_ip == MAP_FAILED) {
        perror("mmap() failed");
        close(mem_fd);
        exit(1);
    }

    devil_ip->PATTERN_SIZE = 16;  // Set pattern size to 16

    if (en) {
        devil_ip->ctrl = 0; // Disable IP temporarily
        devil_ip->ctrl = (0b00001 << CRRESP_pos) // Shared = 0, Dirty = 0, Data = 1 
                       | (      1 << MONEN_pos)     // Enable monitoring
                       | (      1 << EN_pos);       // Enable IP
        printf("Coherent Trojan Configured!\n");
    } else {
        devil_ip->ctrl = 0; // Disable IP
        printf("Coherent Trojan Disabled!\n");
    }

    // Unmap memory and close /dev/mem
    munmap(devil_ip, ALIGN_TO_4096(sizeof(struct devil_ip_regs)));
    close(mem_fd);
}

int main() {
    int mem_fd;
    uint64_t *mmap_base;
    unsigned long base_addr = 0x1000000000UL;
    uint32_t signature[16];

    // configure_BFX_IP(1);

    // printf("Signature\n");
    // get_full_signature_pattern(signature);
    // for (int i = 0; i < 16; i++) {
    //     printf("0x%08x ", signature[i]);
    // }
    // printf("\n");

    // Open /dev/mem to access physical memory
    mem_fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (mem_fd == -1) {
        perror("Error opening /dev/mem");
        exit(1);
    }

    // Map physical memory into user space
    mmap_base = mmap(NULL,     ((BUFFER_SIZE + 4095) / 4096) * 4096, PROT_READ | PROT_WRITE, MAP_SHARED, mem_fd, base_addr);
    if (mmap_base == MAP_FAILED) {
        perror("mmap() failed");
        close(mem_fd);
        exit(1);
    }

    printf("mmap_addr = 0x%016llx\n", base_addr);
    printf("mmap_addr = 0x%016llx\n", mmap_base);

    *mmap_base = 0x1234567801010101;

    printf("Normal Access   : 0x%016llx\n", *mmap_base);
    printf("Vetted 8 Read   : 0x%016llx\n", vetted_uint8_read  ((uint64_t) &mmap_base[0]));
    printf("Vetted 16 Read  : 0x%016llx\n", vetted_uint16_read ((uint64_t) &mmap_base[0]));
    printf("Vetted 32 Read  : 0x%016llx\n", vetted_uint32_read ((uint64_t) &mmap_base[0]));
    printf("Vetted 64 Read  : 0x%016llx\n", vetted_uint64_read ((uint64_t) &mmap_base[0]));

    // printf("\nTest Writes\n");
    // vetted_uint32_write((uint64_t) &mmap_base[0], 0xFFFFFFFF);

    // printf("Normal Access   : 0x%016llx\n", *mmap_base);
    // printf("Vetted 8 Read   : 0x%016llx\n", vetted_uint8_read  ((uint64_t) &mmap_base[0]));
    // printf("Vetted 16 Read  : 0x%016llx\n", vetted_uint16_read ((uint64_t) &mmap_base[0]));
    // printf("Vetted 32 Read  : 0x%016llx\n", vetted_uint32_read ((uint64_t) &mmap_base[0]));
    // printf("Vetted 64 Read  : 0x%016llx\n", vetted_uint64_read ((uint64_t) &mmap_base[0]));
    

    // Unmap memory and close /dev/mem
    munmap(mmap_base, 4096);
    close(mem_fd);

    // configure_BFX_IP(0);
    
    return 0;
}