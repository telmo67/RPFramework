#include <config.h>

VM_IMAGE(baremetal1_image, XSTR(BAO_WRKDIR_IMGS/baremetal1.bin));
VM_IMAGE(baremetal2_image, XSTR(BAO_WRKDIR_IMGS/baremetal2.bin));

#define SPY_COLORS        0b00001111
#define TROJAN_COLORS     0b11110000

struct config config = {
    
    CONFIG_HEADER

    .vmlist_size = 2,
    .vmlist = {   
        { 
            .image = {
                .base_addr = 0x20000000,
                .load_addr = VM_IMAGE_OFFSET(baremetal1_image),
                .size = VM_IMAGE_SIZE(baremetal1_image)
            },
            
            .entry = 0x20000000,
            .cpu_affinity = 0b0010,  

            //.colors = TROJAN_COLORS,
            
            .platform = {
                .cpu_num = 1,
                
                .region_num = 1,
                .regions =  (struct vm_mem_region[]) {
                    {
                        .base = 0x20000000,
                        .size = 0x08000000 
                    }
                },
                .dev_num = 3,
                .devs =  (struct vm_dev_region[]) {
                    {   
                        /* UART1 */
                        .pa = 0xFF010000,
                        .va = 0xFF010000,
                        .size = 0x10000,
                        .interrupts = 
                            (irqid_t[]) {54}                            
                    },
                    {   
                        /* Arch timer interrupt */
                        .interrupt_num = 1,
                        .interrupts = 
                            (irqid_t[]) {27}                         
                    },
                    {   /* PL */
                        .pa = 0x80000000,
                        .va = 0x80000000,
                        .size = 0x30000
                    }
                },
                .arch = {
                    .gic = {
                        .gicd_addr = 0xF9010000,
                        .gicc_addr = 0xF9020000,
                    }
                }
            },
        },
        { 
            .image = {
                .base_addr = 0x00000000,
                .load_addr = VM_IMAGE_OFFSET(baremetal2_image),
                .size = VM_IMAGE_SIZE(baremetal2_image)
            },
            
            .entry = 0x00000000,
            .cpu_affinity=0b0001,

            //.colors = SPY_COLORS,
            
            .platform = {
                .cpu_num = 1,
                
                .region_num = 1,
                .regions =  (struct vm_mem_region[]) {
                    {
                        .base = 0x00000000,
                        .size = 0x8000000 
                    }
                },
                .dev_num = 3,
                .devs =  (struct vm_dev_region[]) {
                    {   
                        /* UART0 */
                        .pa = 0xFF000000,
                        .va = 0xFF000000,
                        .size = 0x10000,
                        .interrupt_num = 1,
                        .interrupts = 
                            (irqid_t[]) {53}                     
                    },
                    {
                        /* Arch timer interrupt */
                        .interrupt_num = 1,
                        .interrupts = 
                            (irqid_t[]) {27}      
                    },
                    {   /* PL */
                        .pa = 0x80000000,
                        .va = 0x80000000,
                        .size = 0x30000
                    },
                },
                .arch = {
                    .gic = {
                        .gicd_addr = 0xF9010000,
                        .gicc_addr = 0xF9020000,
                    }
                }
            },
        }, 
    },
};
