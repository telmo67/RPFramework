
#include "vetted_code_const.h"
#include "salt.h"

.section .text
// Export the function symbol so it can be called from C code
.global vetted_read
.global vetted_write
.global SIGNATURE

// Force the function to be cacheline aligned
.balign CACHELINE_SIZE          

// 8 bytes
vetted_read:
    ldr x0, [x0]      
    ret
// 8 bytes
vetted_write:
    str x1, [x0]      
    ret
// 16 bytes (4 words) signature
SIGNATURE:
    .word COMPILE_TIME_SALT_WORD0
    .word COMPILE_TIME_SALT_WORD1
    .word COMPILE_TIME_SALT_WORD2
    .word COMPILE_TIME_SALT_WORD3
// Padding to make the function cacheline size aligned
PADDING:
    .balign CACHELINE_SIZE