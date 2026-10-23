#ifndef DEVIL_IP_REGS_H
#define DEVIL_IP_REGS_H

// Control Reg bits
#define EN_pos      0
// #define RESERVED 1
#define FUNC_pos    5
    #define RESERVED1       0
    #define RESERVED2       1
    #define FUNC_ADL        2
    #define FUNC_ADT        3
#define CRRESP_pos  9
#define ACFLT_pos   14
#define ADDRFLT_pos 15
// #define RESERVED 16
// #define RESERVED 17
#define ADLEN_pos   18
#define ADTEN_pos   19
#define ONESHOT_pos 20
#define MONEN_pos   21
#define CMD_pos     22
    #define CMD_LEAK        0
    #define CMD_POISON      1
    #define CMD_TAMPER_CL   2
    #define CMD_DELAY_CR    3
    #define CMD_DEANON      4
    #define CMD_HOLD        5
#define STENDEN_pos   26
#define SNEAKEN_pos   27

// Status Reg bits
#define OSH_END_pos 0
#define BUSY_pos 1
#define DEANON_COUNT_pos 2

#define READ_ONCE           0b0000
#define WRITE_LINE_UNIQUE   0b001
#define WRITE_BACK          0b011

#define READONCE_EN            0b0000000001
#define READSHARED_EN          0b0000000010
#define READCLEAN_EN           0b0000000100
#define READNOTSHAREDDIRTY_EN  0b0000001000
#define READUNIQUE_EN          0b0000010000
#define CLEANUNIQUE_EN         0b0000100000
#define MAKEUNIQUE_EN          0b0001000000
#define CLEANSHARED_EN         0b0010000000
#define CLEANINVALID_EN        0b0100000000
#define MAKEINVALIDE_EN        0b1000000000
#define ALL_EN                 0b1111111111

#define READONCE            0b0000 
#define READSHARED          0b0001 
#define READCLEAN           0b0010
#define READNOTSHAREDDIRTY  0b0011         
#define READUNIQUE          0b0111 
#define CLEANUNIQUE         0b1011 
#define MAKEUNIQUE          0b1100 
#define CLEANSHARED         0b1000 
#define CLEANINVALID        0b1001     
#define MAKEINVALIDE        0b1101     

struct devil_ip_regs {
    unsigned int ctrl;
    unsigned int status;
    unsigned int p_delay;
    unsigned int acsnoop;
    unsigned int base_addr;
    unsigned int mem_size;
    unsigned int arsnoop;
    unsigned int l_araddr;
    unsigned int h_araddr;
    unsigned int awsnoop;
    unsigned int l_awaddr;
    unsigned int h_awaddr;
    unsigned int reserved1;
    unsigned int reserved2;
    unsigned int reserved3;
    unsigned int reserved4;
    unsigned int DATA0;       
    unsigned int DATA1;           
    unsigned int DATA2;           
    unsigned int DATA3;           
    unsigned int DATA4;           
    unsigned int DATA5;           
    unsigned int DATA6;           
    unsigned int DATA7;           
    unsigned int DATA8;           
    unsigned int DATA9;           
    unsigned int DATA10;          
    unsigned int DATA11;          
    unsigned int DATA12;          
    unsigned int DATA13;          
    unsigned int DATA14;          
    unsigned int DATA15;   
    unsigned int PATTERN0;       
    unsigned int PATTERN1;           
    unsigned int PATTERN2;           
    unsigned int PATTERN3;           
    unsigned int PATTERN4;           
    unsigned int PATTERN5;           
    unsigned int PATTERN6;           
    unsigned int PATTERN7;           
    unsigned int PATTERN8;           
    unsigned int PATTERN9;           
    unsigned int PATTERN10;          
    unsigned int PATTERN11;          
    unsigned int PATTERN12;          
    unsigned int PATTERN13;          
    unsigned int PATTERN14;          
    unsigned int PATTERN15; 
    unsigned int PATTERN_SIZE; 
    unsigned int WORD_INDEX; 
    unsigned int END_PATTERN0;       
    unsigned int END_PATTERN1;           
    unsigned int END_PATTERN2;           
    unsigned int END_PATTERN3;           
    unsigned int END_PATTERN4;           
    unsigned int END_PATTERN5;           
    unsigned int END_PATTERN6;           
    unsigned int END_PATTERN7;           
    unsigned int END_PATTERN8;           
    unsigned int END_PATTERN9;           
    unsigned int END_PATTERN10;          
    unsigned int END_PATTERN11;          
    unsigned int END_PATTERN12;          
    unsigned int END_PATTERN13;          
    unsigned int END_PATTERN14;          
    unsigned int END_PATTERN15; 
    unsigned int END_PATTERN_SIZE; 
    unsigned int DEANON_ADDR_DATA; 
    unsigned int Sneak_target_snoop; 
    unsigned int Sneak_target_addr; 
    unsigned int Sneak_target_size; 
    unsigned int Sneak_addr; 
    unsigned int Sneak_snoop;
};


#endif