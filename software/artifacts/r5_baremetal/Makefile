CROSS_COMPILE ?= arm-none-eabi-

CC      := $(CROSS_COMPILE)gcc
OBJCOPY := $(CROSS_COMPILE)objcopy
SIZE    := $(CROSS_COMPILE)size
NM      := $(CROSS_COMPILE)nm

TARGET  := r5_baremetal.elf
BIN     := r5_baremetal.bin

CPU_FLAGS := -mcpu=cortex-r5 -mfloat-abi=hard -mfpu=vfpv3-d16
DEFS := -DARMR5 -DSDT
WARN_FLAGS := -Wall -Wextra
# OPT_FLAGS  := -O3 -g -ffast-math
OPT_FLAGS  := -O0 -g   # this enables better debugging and more accurate profiling results, at the cost of performance
SEC_FLAGS  := -ffunction-sections -fdata-sections

INCLUDES := \
	-I./src \
	-I./src/inc \
	-I./bsp/include

CFLAGS := $(CPU_FLAGS) $(DEFS) $(WARN_FLAGS) $(OPT_FLAGS) $(SEC_FLAGS) $(INCLUDES)

LDFLAGS := \
	$(CPU_FLAGS) \
	-Wl,--gc-sections \
	-Wl,--wrap=phy_setup_emacps \
	-T./bsp/lscript.ld

# Keep only the files relevant to the R5 ZynqMP echo app
SRCS := \
	src/main.c \
	src/echo.c \
	src/platform.c \
	src/platform_zynqmp.c \
	src/phy_recovery.c \
	src/my_irq.c \
	src/my_ocm.c

OBJS := $(SRCS:.c=.o)
DEPS := $(OBJS:.o=.d)

LIBS := \
	-Wl,--start-group \
	./bsp/lib/liblwip220.a \
	./bsp/lib/libxil.a \
	./bsp/lib/libxilstandalone.a \
	./bsp/lib/libxiltimer.a \
	-lc \
	-lgcc \
	-Wl,--end-group

.PHONY: all clean symbols

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(OBJS) $(LDFLAGS) $(LIBS) -o $@
	$(SIZE) $@
	$(OBJCOPY) -O binary $@ $(BIN)

src/%.o: src/%.c
	$(CC) $(CFLAGS) -MMD -MP -c $< -o $@

symbols:
	@echo "== platform.o =="; $(NM) src/platform.o | egrep 'init_platform|platform_enable_interrupts|TcpFastTmrFlag|TcpSlowTmrFlag|dhcp_timoutcntr' || true
	@echo "== platform_zynqmp.o =="; $(NM) src/platform_zynqmp.o | egrep 'init_platform|platform_enable_interrupts|TcpFastTmrFlag|TcpSlowTmrFlag|dhcp_timoutcntr' || true

clean:
	rm -f $(OBJS) $(DEPS) $(TARGET) $(BIN)

-include $(DEPS)
