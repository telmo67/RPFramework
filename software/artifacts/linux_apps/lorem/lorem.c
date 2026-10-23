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

#include "vetted_code.h"
#include "bfx_ip_regs.h"

#define CACHELINE_SIZE 64

// struct configuration_s {
//   uint8_t key    [16];
//   uint8_t nonce  [ 8];
//   uint8_t iv     [ 8];
//   uint8_t padding[32];
// };


// int open_device(const char* device_name) {
//   int fd = open(device_name, O_RDWR);
//   if (fd == -1) {
//     printf("Could not open %s\n", device_name);
//     exit(1);
//   }
//   return fd;
// }

// void* mmap_device(int fd, uint64_t size, const char* device_name) {
//   void* ptr = (void*)mmap(0, size, PROT_READ|PROT_WRITE, MAP_SHARED, fd, 0);
//   if (ptr == MAP_FAILED) {
//     printf("Could not mmap %s\n", device_name);
//     exit(1);
//   }
//   return ptr;
// }

// void mmap_release(void* target, int fd, uint64_t size, const char* device_name) {
//   int ret = munmap(target, size);
//   if (ret == -1) {
//     close(fd);
//     printf("Could not munmap %s\n", device_name);
//     exit(1);
//   }
//   close(fd);
// }


#define BUFFER_SIZE           2048
#define ALIGN_TO_4096(x)      (((x) + 4095) / 4096) * 4096

#define ENCRYPTED_ARENA_SIZE  BUFFER_SIZE*sizeof(char)
#define ENCRYPTED_FRAME_SIZE  BUFFER_SIZE*sizeof(char)
#define DECIM_CONF_SIZE       sizeof(struct configuration_s)
#define DECIM_ARENA_SIZE      BUFFER_SIZE*sizeof(char)
#define DECIM_FRAME_SIZE      BUFFER_SIZE*sizeof(char)

#define ENCRYPTED_ARENA_ADDR  0x0800000000UL
#define ENCRYPTED_FRAME_ADDR  0x0840000000UL
#define DECIM_CONF_ADDR       0x0080000000UL
#define DECIM_ARENA_ADDR      0x1000000000UL
#define DECIM_FRAME_ADDR      0x1040000000UL

void populate_from_file(void* dest, uint64_t size, const char* file_name) {
  FILE* file = fopen(file_name, "rb");
  if (file == NULL) {
    printf("Error opening %s\n", file_name);
    exit(1);
  }
  fread(dest, sizeof(void), size, file);
  fclose(file);
}

void lorem(){
  static int init = 0;
  int mem_fd;
  uint64_t *mmap_base;
  mem_fd = open("/dev/mem", O_RDWR | O_SYNC);
  if (mem_fd == -1) {
      perror("Error opening /dev/mem");
      exit(1);
  }
  // Place the encrypted data in memory position 1
  char* cyphertext = (char*) mmap(NULL, ALIGN_TO_4096(ENCRYPTED_ARENA_SIZE), PROT_READ | PROT_WRITE, MAP_SHARED, mem_fd, ENCRYPTED_ARENA_ADDR);

  // Place the decrypted data in memory position 2 to emulate the DecIM IP, the 
  // BFX IP will read from this memory position to return the decrypted data.
  char* emulate_decim = (char*) mmap(NULL, ALIGN_TO_4096(ENCRYPTED_ARENA_SIZE), PROT_READ | PROT_WRITE, MAP_SHARED, mem_fd, ENCRYPTED_FRAME_ADDR);
 
  if(!init){
    init = 1;
    populate_from_file(cyphertext, ENCRYPTED_ARENA_SIZE, "encrypted_arena.bin");
    populate_from_file(emulate_decim, ENCRYPTED_ARENA_SIZE, "decrypted.bin");
  }

  char* plaintext_answer = (char*)malloc(BUFFER_SIZE*sizeof(char));
  populate_from_file(plaintext_answer, BUFFER_SIZE*sizeof(char), "decrypted.bin");

  char data8; 

  // Compare data (decrypted with emulation of DecIM) with (plaintext)
  for (uint32_t i = 0; i < BUFFER_SIZE/128; i++) {
    data8 = (char) vetted_uint8_read(i); // i is the offset on memory
    if (plaintext_answer[i] != data8) {
      printf("Missmatch at index %u (%c != %c).\n", i, plaintext_answer[i], data8);
    }
  }

  for (uint32_t i = 0; i < 64; i = i+4) {
    printf("Content at index %02u: 0x%08x\n", i, vetted_uint32_read(i));
  }

  printf("Done!\n");

  // Unmap
  munmap(cyphertext, ALIGN_TO_4096(ENCRYPTED_ARENA_SIZE) );
  munmap(emulate_decim, ALIGN_TO_4096(ENCRYPTED_ARENA_SIZE) );

  free(plaintext_answer);
  close(mem_fd);
}

int main() {
    char input[10];  // Buffer to hold user input

    // Continuously prompt for actions until the user types "exit"
    while (1) {
        printf("Enter cmd [bfx | lorem | burn | dis ]: ");
        // printf("Enter cmd [config | start | burn | lorem | exit]: ");
        if (fgets(input, sizeof(input), stdin) != NULL) {
            // Remove the newline character from the input
            input[strcspn(input, "\n")] = '\0';

            // Check the input and execute corresponding actions
            if (strcmp(input, "bfx") == 0) {
                bfx(BFX_SETUP);
                touch_signature();
                bfx(BFX_WAIT_SETUP);
                bfx(BFX_MONITOR_VETTED_CODE);
            } else if (strcmp(input, "burn") == 0) {
                bfx(BFX_BURN);
            } 
            else if (strcmp(input, "dis") == 0) {
                bfx(BFX_DISABLE);
            } else if (strcmp(input, "lorem") == 0) {
              printf("\n");
              lorem();
            } else {
                printf("Invalid action: %s\n", input);
                printf("Valid actions are: [bfx | lorem | dis ]\n");
            }
        } else {
            printf("Error reading input.\n");
        }
    }

    return 0;
}
