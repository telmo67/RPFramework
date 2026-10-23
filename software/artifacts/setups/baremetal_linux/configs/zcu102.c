#include <config.h>

VM_IMAGE(linux_VM, XSTR(BAO_WRKDIR_IMGS/linux.bin));
VM_IMAGE(baremetal, XSTR(BAO_WRKDIR_IMGS/baremetal.bin));

#define LINUX_COLORS        0b00001111
#define BAREMETAL_COLORS    0b11110000

struct config config = {
    
    CONFIG_HEADER

    .vmlist_size = 2,
    .vmlist = {
        { 
            .image = {
                .base_addr = 0x40000000,
                .load_addr = VM_IMAGE_OFFSET(linux_VM),
                .size = VM_IMAGE_SIZE(linux_VM)
            },

            .entry = 0x40000000,
            .cpu_affinity=0b0001,

            //.colors = LINUX_COLORS,
            
            .platform = {
                .cpu_num = 1,

                .region_num = 1,
                .regions =  (struct vm_mem_region[]) {
                    {
                        .base = 0x40000000,
                        .size = 0x10000000
                    },
                    /*{
                        .base = 0x70000000,
                        .size = 0x01000000,
                        .place_phys = true,
                        .phys = 0x70000000
                    }*/
                },

                //.dev_num = 4,
                .dev_num = 3,
                .devs =  (struct vm_dev_region[]) {
                    {   
                        /* UART1 */
                        .pa = 0xFF010000,
                        .va = 0xFF010000,
                        .size = 0x1000,
                        .interrupt_num = 1,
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
                    },
                },

                .arch = {
                    .gic = {
                        .gicc_addr = 0xF9020000,
                        .gicd_addr = 0xF9010000
                    },
                }
            },
        },
        
        { 
            .image = {
                .base_addr = 0x20000000,
                .load_addr = VM_IMAGE_OFFSET(baremetal),
                .size = VM_IMAGE_SIZE(baremetal)
            },
        
            .entry = 0x20000000,
            .cpu_affinity=0b1100,

            //.colors = BAREMETAL_COLORS,
        
            .platform = {
                .cpu_num = 2,
        
                .region_num = 1,
                .regions =  (struct vm_mem_region[]) {
                    {
                        .base = 0x20000000,
                        .size = 0x08000000
                    }
                },
        
                .dev_num = 3, // 3 -> 4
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
                    //{   /* HP0 (S_AXI_HP0_FPD) */
                    //    .id = 0xE80,
                    //    .pa = 0xFD380000,
                    //    .va = 0xFD380000,
                    //    .size = 0x10000
                    //}
                },
        
                .arch = {
                    .gic = {
                        .gicd_addr = 0xF9010000,
                        .gicc_addr = 0xF9020000,
                    }
                }
            },
        }
    },
};
