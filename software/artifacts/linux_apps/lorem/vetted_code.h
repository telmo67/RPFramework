#ifndef VETTED_CODE_H
#define VETTED_CODE_H

#include "vetted_code_const.h"

extern uint64_t DATA_POOL;

//------------------------------------------------------------------------------
// get_full_signature_pattern will print the full signature pattern for a given
// signature for latter be used to configure the BFX IP.
//------------------------------------------------------------------------------
void get_full_signature_pattern(uint32_t *pattern, uint8_t size);

//------------------------------------------------------------------------------
// This function will touch the first cache line of vetted_code for the BFX IP 
// to get the base address (PA) of the vetted code.
//------------------------------------------------------------------------------
void touch_signature(void);


//------------------------------------------------------------------------------
// vetted_uintxx_read/write will access the memory at address addr through BFX.
// - This is a simple wrapper around the memory access that allows the BFX IP to
//   recognize that the memory access is from vetted code.
// - A signature generated from a compile-time salt is inserted to "sign" the code.
//------------------------------------------------------------------------------
uint8_t  vetted_uint8_read   (uint64_t addr);
uint16_t vetted_uint16_read  (uint64_t addr);
uint32_t vetted_uint32_read  (uint64_t addr);
uint64_t vetted_uint64_read  (uint64_t addr);

//------------------------------------------------------------------------------
// vetted_uintxx_write will access the memory at address addr through BFX.
// - This is a simple wrapper around the memory access that allows the BFX IP to
//   recognize that the memory access is from vetted code.
// - A signature generated from a compile-time salt is inserted to "sign" the code.
//------------------------------------------------------------------------------
void vetted_uint8_write   (uint64_t addr, uint8_t  data);
void vetted_uint16_write  (uint64_t addr, uint16_t data);
void vetted_uint32_write  (uint64_t addr, uint32_t data);
void vetted_uint64_write  (uint64_t addr, uint64_t data);

#endif