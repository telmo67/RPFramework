
#include "vetted_code_const.h"
#include "salt.h"

#define SECTION_SIZE CACHELINE_SIZE*64

.section .text

.balign SECTION_SIZE
//------------------------------------------------------------------------------
// Setup Vetted Code - This code is just to get the base address of this section
//------------------------------------------------------------------------------
// Export the function symbol so it can be called from C code
.global SIGNATURE

// [1st 4 words of the cacheline]
SIGNATURE:
    .word COMPILE_TIME_SALT_WORD0
    .word COMPILE_TIME_SALT_WORD1
    .word COMPILE_TIME_SALT_WORD2
    .word COMPILE_TIME_SALT_WORD3
// [2nd 4 words of the cacheline]
    nop
    nop
    nop
    nop
// [3rd 4 words of the cacheline]
    nop
    nop
    nop
    nop
// [4th 4 words of the cacheline]
    nop
    nop
    nop
    nop

.balign 16*CACHELINE_SIZE  // some value to ensure no prefetching next CLs


//------------------------------------------------------------------------------
// Vetted Reads
//------------------------------------------------------------------------------
// Export the function symbol so it can be called from C code
.global vetted_read_8
.global vetted_read_16
.global vetted_read_32
.global vetted_read_64


.balign CACHELINE_SIZE  

# We are acessing the code first just because the BFX IP is not ready yet to deal with
# wraping accesses. So we have to always get the cache line in order, i.e.,
# access the first 4 words of the cacheline first, then the next 4 words, etc.. 
# This is not a limitation, just a workaround for the current BFX IP version 

// [1st 4 words of the cacheline]
vetted_read_8:
    ldr x1, =DATA_POOL
    // data pool index
    add x1, x1, w0, uxtw 
    ldrb w0, [x1]
    ret 
// [2nd 4 words of the cacheline] SIGNATURE:
    .word COMPILE_TIME_SALT_WORD0
    .word COMPILE_TIME_SALT_WORD1
    .word COMPILE_TIME_SALT_WORD2
    .word COMPILE_TIME_SALT_WORD3
// [3rd 4 words of the cacheline]
    nop
    nop
    nop
    nop
// [4th 4 words of the cacheline]
    nop
    nop
    nop
    nop


.balign CACHELINE_SIZE          
// [1st 4 words of the cacheline]
vetted_read_16:
    ldr x1, =DATA_POOL
    // data pool index
    add x1, x1, w0, uxtw 
    ldrh w0, [x1]
    ret 
// [2nd 4 words of the cacheline] SIGNATURE:
    .word COMPILE_TIME_SALT_WORD0
    .word COMPILE_TIME_SALT_WORD1
    .word COMPILE_TIME_SALT_WORD2
    .word COMPILE_TIME_SALT_WORD3
// [3rd 4 words of the cacheline]
    nop
    nop
    nop
    nop
// [4th 4 words of the cacheline]
    nop
    nop
    nop
    nop

.balign CACHELINE_SIZE          
// [1st 4 words of the cacheline]
vetted_read_32:
    ldr x1, =DATA_POOL
    // data pool index
    add x1, x1, w0, uxtw 
    ldr w0, [x1]
    ret 
// [2nd 4 words of the cacheline] SIGNATURE:
    .word COMPILE_TIME_SALT_WORD0
    .word COMPILE_TIME_SALT_WORD1
    .word COMPILE_TIME_SALT_WORD2
    .word COMPILE_TIME_SALT_WORD3
// [3rd 4 words of the cacheline]
    nop
    nop
    nop
    nop
// [4th 4 words of the cacheline]
    nop
    nop
    nop
    nop

.balign CACHELINE_SIZE          
// [1st 4 words of the cacheline]
vetted_read_64:
    ldr x1, =DATA_POOL
    // data pool index
    add x1, x1, w0, uxtw 
    ldr x0, [x1]
    ret 
// [2nd 4 words of the cacheline] SIGNATURE:
    .word COMPILE_TIME_SALT_WORD0
    .word COMPILE_TIME_SALT_WORD1
    .word COMPILE_TIME_SALT_WORD2
    .word COMPILE_TIME_SALT_WORD3
// [3rd 4 words of the cacheline]
    nop
    nop
    nop
    nop
// [4th 4 words of the cacheline]
    nop
    nop
    nop
    nop

.balign 16*CACHELINE_SIZE  // some value to ensure no prefetching next CLs

//------------------------------------------------------------------------------
// DATA_POOL
//------------------------------------------------------------------------------
.global DATA_POOL

DATA_POOL:
// [1st 4 words of the cacheline]
    .word COMPILE_TIME_SALT_WORD0
    .word COMPILE_TIME_SALT_WORD1
    .word COMPILE_TIME_SALT_WORD2
    .word COMPILE_TIME_SALT_WORD3
// [2nd 4 words of the cacheline] 
    nop
    nop
    nop
    nop
// [3rd 4 words of the cacheline]
    nop
    nop
    nop
    nop
// [4th 4 words of the cacheline]
    nop
    nop
    nop
    nop
END_POOL:

// BFX will inject here the Data
# DATA_POOL:
#     .word 0xdeadbeef
#     .word 0xdeadbeef
#     .word 0xdeadbeef
#     .word 0xdeadbeef
#     .word etc...



# //------------------------------------------------------------------------------
# // Vetted Reads
# //------------------------------------------------------------------------------
# // Export the function symbol so it can be called from C code
# .global vetted_read_8
# .global vetted_read_16
# .global vetted_read_32
# .global vetted_read_64

# .global SIGNATURE

# // Force the function to be cacheline aligned
# .balign CACHELINE_SIZE          

# // [first 4 words of the cacheline]
# // We are doing a code poll just because the BFX IP is not ready yet to deal with
# // wraping accesses. So we have to always get the cache line in order, i.e.,
# // access the first 8 words of the cacheline first, then the next 8 words, etc.. 
# // This is not a tchenolougy limitation, but a workaround for the current BFX IP version 
# vetted_read_8:
#     b read_byte
# vetted_read_16:
#     b read_2bytes
# vetted_read_32:
#     b read_4bytes
# vetted_read_64:
#     b read_8bytes

# // [second 4 words of the cacheline]
# // If we need space in the cacheline, we can put the selection of the byte in 
# // the C code, and here always access 64 bits. Or we can create a cahce line
# // per read and write type. Then, once we know the relative offest of each
# // cache line, by having a match in one cache line, we will now the PA of all
# // cache lines.
# read_byte:
#     ldrb w0, [x0]      
#     ret
# read_2bytes:
#     ldrh w0, [x0]      
#     ret

# // [third 4 words of the cacheline]
# read_4bytes:
#     ldr w0, [x0]      
#     ret
# read_8bytes:
#     ldr x0, [x0]        
#     ret

# // [fourth 4 words of the cacheline]
# SIGNATURE:
#     .word COMPILE_TIME_SALT_WORD0
#     .word COMPILE_TIME_SALT_WORD1
#     .word COMPILE_TIME_SALT_WORD2
#     .word COMPILE_TIME_SALT_WORD3



//------------------------------------------------------------------------------
# SIGNATURE:
#     .word COMPILE_TIME_SALT_WORD0
#     .word COMPILE_TIME_SALT_WORD1DD
#     .word COMPILE_TIME_SALT_WORD2
#     .word COMPILE_TIME_SALT_WORD3
# vetted_read:
#     ldr x1, =DATA_POOL
#     ldr x0, [x1]


# .balign 16*CACHELINE_SIZE  // some value to ensure no prefetching 

# // Code in memory
# DATA_POOL:
#     .word COMPILE_TIME_SALT_WORD0
#     .word COMPILE_TIME_SALT_WORD1
#     .word COMPILE_TIME_SALT_WORD2
#     .word COMPILE_TIME_SALT_WORD3

# // BFX Injected Data Pool
# DATA_POOL:
#     .word 0xdeadbeef
#     .word 0xdeadbeef
#     .word 0xdeadbeef
#     .word 0xdeadbeef
#     .word etc...

# .balign 16*CACHELINE_SIZE  // some value to ensure no prefetching 

# BFX_INVALIDATE:
#     str x0, [x1] // Force invalidation
#     ret


# //------------------------------------------------------------------------------
# // Vetted Writes
# //------------------------------------------------------------------------------
# // Export the function symbol so it can be called from C code
# .global vetted_write_8
# .global vetted_write_16
# .global vetted_write_32
# .global vetted_write_64

# // Force the function to be cacheline aligned
# .balign CACHELINE_SIZE          

# // [first 4 words of the cacheline]
# vetted_write_8:
#     b write_byte
# vetted_write_16:
#     b write_2bytes
# vetted_write_32:
#     b write_4bytes
# vetted_write_64:
#     b write_8bytes

# // [second 4 words of the cacheline]
# write_byte:
#     strb w1, [x0]      
#     ret
# write_2bytes:
#     strh w1, [x0]      
#     ret

# // [third 4 words of the cacheline]
# write_4bytes:
#     str w1, [x0]      
#     ret
# write_8bytes:
#     str x1, [x0]      
#     ret

# // [fourth 4 words of the cacheline]
# SIGNATURE_1:
#     .word COMPILE_TIME_SALT_WORD0
#     .word COMPILE_TIME_SALT_WORD1
#     .word COMPILE_TIME_SALT_WORD2
#     .word COMPILE_TIME_SALT_WORD3