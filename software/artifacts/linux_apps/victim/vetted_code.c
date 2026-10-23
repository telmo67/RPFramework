#include <stdio.h>
#include <stdint.h> 
#include "vetted_code.h"

extern void SIGNATURE();

void get_full_signature_pattern(uint32_t* pattern){
    uint32_t *ptr = (uint32_t*) SIGNATURE;
    for (int i = 0; i < 16; i++){
        // printf("0x%08x \n", ptr[i]);
        pattern[i] = ptr[i];
    }
}

extern uint64_t vetted_read(uint64_t addr);

uint8_t vetted_uint8_read(uint64_t addr){
    uint8_t data = (uint8_t) vetted_read(addr);
    // When code execution reaches here, the BFX IP can safely burn the vetted_code  
    // and data from cache. At this point, the data is already in the CPU's registers.
    // This hardware-based burn ensures that the data is not accessible by any other code.
    // INSERT_SIGNATURE(BURNING_POINT); 
    return data;
}

uint16_t vetted_uint16_read(uint64_t addr){
    return (uint16_t) vetted_read(addr);
    // INSERT_SIGNATURE(BURNING_POINT); 
}

uint32_t vetted_uint32_read(uint64_t addr){
    return (uint32_t) vetted_read(addr);
    // INSERT_SIGNATURE(BURNING_POINT); 
}

uint64_t vetted_uint64_read(uint64_t addr){
    return vetted_read(addr);
    // INSERT_SIGNATURE(BURNING_POINT); 
}

extern uint64_t vetted_write(uint64_t addr, uint64_t data);

void vetted_uint8_write(uint64_t addr, uint8_t data){
    // Read the existing 64-bit value at the address and mask out the lowest byte
    uint64_t data64 = (vetted_uint64_read(addr) & 0xFFFFFFFFFFFFFF00) | data;
    vetted_write(addr,  data64);
}

void vetted_uint16_write(uint64_t addr, uint16_t data){
    uint64_t data64 = (vetted_uint64_read(addr) & 0xFFFFFFFFFFFF0000) | data;
    vetted_write(addr, (uint64_t) data64);
}

void vetted_uint32_write(uint64_t addr, uint32_t data){
    uint64_t data64 = (vetted_uint64_read(addr) & 0xFFFFFFFF00000000) | data;
    vetted_write(addr, (uint64_t) data64);
}

void vetted_uint64_write(uint64_t addr, uint64_t data){
    vetted_write(addr, data);
}