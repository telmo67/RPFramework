#include <stdio.h>
#include <stdint.h> 
#include "vetted_code.h"
#include "bfx_ip_regs.h"

extern void SIGNATURE();

void get_full_signature_pattern(uint32_t* pattern, uint8_t size){
    uint32_t *ptr = (uint32_t*) SIGNATURE;
    for (int i = 0; i < size; i++){
        pattern[i] = ptr[i];
    }
}
void touch_signature(void){
    uint32_t *ptr = (uint32_t*) SIGNATURE;
    uint32_t dummy_read = *ptr;
    return;
}

extern uint64_t vetted_read_8 (uint8_t word_index);
extern uint64_t vetted_read_16(uint8_t word_index);
extern uint64_t vetted_read_32(uint8_t word_index);
extern uint64_t vetted_read_64(uint8_t word_index);

// If we need space in the cacheline, we can do this instead 
// uint8_t vetted_uint8_read(uint64_t addr){
//     char index = addr & 0b111;
//     //Select the byte from the 64-bit data
//     uint8_t data = ((vetted_read(addr&~0b111)) >> index) & 0xFF;
//     // When code execution reaches here, the BFX IP can safely burn the vetted_code  
//     // and data from cache. At this point, the data is already in the CPU's registers.
//     // This hardware-based burn ensures that the data is not accessible by any other code.
//     // INSERT_SIGNATURE(BURNING_POINT); 
//     return data;
// }

uint8_t vetted_uint8_read(uint64_t addr){
    uint8_t data;
    bfx_data_offset(addr&PAGE_MASK);
    data = (uint8_t) vetted_read_8(addr&0b111111);
    // When code execution reaches here, the BFX IP can safely burn the vetted_code  
    // and data from cache. At this point, the data is already in the CPU's registers.
    // This hardware-based burn ensures that the data is not accessible by any other code.
    // bfx(BFX_BURN);
    return data;
}

uint16_t vetted_uint16_read(uint64_t addr){
    uint16_t data;
    bfx_data_offset(addr&PAGE_MASK);
    data = (uint16_t) vetted_read_16(addr&0b111110);
    bfx(BFX_BURN);
    return data;
}

uint32_t vetted_uint32_read(uint64_t addr){
    uint32_t data;
    bfx_data_offset(addr&PAGE_MASK);
    data = (uint32_t) vetted_read_32(addr&0b111100);
    // bfx(BFX_BURN);
    return data;
}

uint64_t vetted_uint64_read(uint64_t addr){
    uint64_t data;
    bfx_data_offset(addr&PAGE_MASK);
    data = (uint64_t) vetted_read_64(addr&0b111000);
    bfx(BFX_BURN);
    return data;
}

// extern void vetted_write_8  (uint64_t addr, uint8_t  data);
// extern void vetted_write_16 (uint64_t addr, uint16_t data);
// extern void vetted_write_32 (uint64_t addr, uint32_t data);
// extern void vetted_write_64 (uint64_t addr, uint64_t data);

// void vetted_uint8_write(uint64_t addr, uint8_t data){
//     vetted_write_8(addr,  (uint8_t) data );
// }

// void vetted_uint16_write(uint64_t addr, uint16_t data){
//     vetted_write_16(addr, data);
// }

// void vetted_uint32_write(uint64_t addr, uint32_t data){
//     vetted_write_32(addr, data);
// }

// void vetted_uint64_write(uint64_t addr, uint64_t data){
//     vetted_write_64(addr, data);
// }