# Builds the CAN FD example with arm-none-eabi-gcc against the Nuvoton M460 BSP.
BSP     ?= m460bsp
BSP_TAG ?= v3.00.005
CROSS   ?= arm-none-eabi-
BUILD   := build
TARGET  := $(BUILD)/m467-canfd

DEVICE  := $(BSP)/Library/Device/Nuvoton/m460
DRIVER  := $(BSP)/Library/StdDriver
LDFILE  := $(DEVICE)/Source/GCC/gcc_arm.ld

ifeq ($(filter bsp clean,$(MAKECMDGOALS)),)
ifeq ($(wildcard $(LDFILE)),)
$(error Nuvoton BSP not found in "$(BSP)". Run "make bsp" first or set BSP=/path/to/m460bsp)
endif
endif

VENDOR  := $(DEVICE)/Source/system_m460.c \
           $(addprefix $(DRIVER)/src/,clk.c sys.c uart.c gpio.c retarget.c canfd.c)
OBJS    := $(BUILD)/main.o $(BUILD)/startup_m460.o \
           $(addprefix $(BUILD)/,$(notdir $(VENDOR:.c=.o)))

CPU     := -mcpu=cortex-m4 -mthumb -mfpu=fpv4-sp-d16 -mfloat-abi=softfp
CFLAGS  := $(CPU) -std=gnu11 -Os -g -Wall -funsigned-char -fshort-enums \
           -ffunction-sections -fdata-sections --specs=nano.specs \
           -I$(BSP)/Library/CMSIS/Include -I$(DEVICE)/Include -I$(DRIVER)/inc
LDFLAGS := $(CPU) -T$(LDFILE) --specs=nano.specs -Wl,--gc-sections \
           -Wl,-Map=$(TARGET).map

vpath %.c src $(DEVICE)/Source $(DRIVER)/src
vpath %.S $(DEVICE)/Source/GCC

.PHONY: all bsp clean
all: $(TARGET).bin $(TARGET).hex

# Fetches only the parts of the BSP that the build needs.
bsp:
	git clone --depth 1 --branch $(BSP_TAG) --filter=blob:none --sparse \
	  https://github.com/OpenNuvoton/m460bsp $(BSP)
	git -C $(BSP) sparse-checkout set Library/CMSIS/Include \
	  Library/Device/Nuvoton/m460 Library/StdDriver

$(BUILD)/%.o: %.c | $(BUILD)
	$(CROSS)gcc $(CFLAGS) -c $< -o $@

$(BUILD)/%.o: %.S | $(BUILD)
	$(CROSS)gcc $(CPU) -c $< -o $@

$(TARGET).elf: $(OBJS)
	$(CROSS)gcc $(LDFLAGS) $^ -o $@
	$(CROSS)size $@

$(TARGET).bin: $(TARGET).elf
	$(CROSS)objcopy -O binary $< $@

$(TARGET).hex: $(TARGET).elf
	$(CROSS)objcopy -O ihex $< $@

$(BUILD):
	mkdir -p $@

clean:
	rm -rf $(BUILD)
