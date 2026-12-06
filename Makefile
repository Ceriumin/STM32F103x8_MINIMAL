
# ==========================================
# Toolchain configuration
# ==========================================

MCU      = cortex-m3
CC       = arm-none-eabi-gcc
OBJCOPY  = arm-none-eabi-objcopy
SIZE     = arm-none-eabi-size
STFLASH  = st-flash

# ==========================================
# Project configuration
# ==========================================

TARGET     = firmware
ELF        = $(TARGET).elf
BIN        = $(TARGET).bin
MAP        = $(TARGET).map

FLASH_ADDR = 0x08000000

SOURCES = main.c startup.c systick.c

OBJECTS = $(SOURCES:.c=.o)
DEPS    = $(OBJECTS:.o=.d)

# ==========================================
# Compiler flags
# ==========================================

CFLAGS = -Wall -Wextra -Werror -Wundef -Wshadow \
         -Wdouble-promotion -Wformat-truncation \
         -Wconversion -fno-common \
         -g3 -Os \
         -ffunction-sections -fdata-sections \
         -MMD -MP \
         -I. \
         -mcpu=$(MCU) \
         -mthumb

# ==========================================
# Linker flags
# ==========================================

LDFLAGS = -Tlink.ld \
          -nostartfiles \
          -nostdlib \
          --specs=nano.specs \
          -mcpu=$(MCU) \
          -mthumb \
          -lc -lgcc \
          -Wl,--gc-sections \
          -Wl,-Map=$(MAP)

# ==========================================
# Build targets
# ==========================================

.PHONY: all build flash clean size

all: build

build: $(ELF) $(BIN)
	@echo "Build complete!"

# Link object files into ELF
$(ELF): $(OBJECTS) link.ld
	$(CC) $(OBJECTS) $(LDFLAGS) -o $@
	$(SIZE) $@

# Convert ELF into raw binary
$(BIN): $(ELF)
	$(OBJCOPY) -O binary $< $@

# Compile individual C files
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# ==========================================
# Flash using ST-Link
# ==========================================

flash: $(BIN)
	$(STFLASH) --reset write $(BIN) $(FLASH_ADDR)

# ==========================================
# Display firmware size
# ==========================================

size: $(ELF)
	$(SIZE) $(ELF)

# ==========================================
# Clean generated files
# ==========================================

clean:
	rm -f $(OBJECTS) $(DEPS) $(ELF) $(BIN) $(MAP)

# Include generated header dependencies
-include $(DEPS)

