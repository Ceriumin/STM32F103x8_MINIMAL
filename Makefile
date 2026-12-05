
MCU = cortex-m3

CC = arm-none-eabi-gcc
OPENOCD = openocd

CFLAGS ?= -W -Wall -Wextra -Werror -Wundef -Wshadow \
          -Wdouble-promotion -Wformat-truncation \
          -fno-common -Wconversion \
          -g3 -Os \
          -ffunction-sections -fdata-sections \
          -I. \
          -mcpu=$(MCU) \
          -mthumb \
          $(EXTRA_CFLAGS)

LDFLAGS ?= -Tlink.ld \
           -nostartfiles \
           -nostdlib \
           --specs=nano.specs \
           -lc -lgcc \
           -Wl,--gc-sections \
           -Wl,-Map=$@.map

SOURCES = main.c

TARGET = firmware
ELF = $(TARGET).elf

build: $(ELF)

$(ELF): $(SOURCES) link.ld
	$(CC) $(CFLAGS) $(SOURCES) $(LDFLAGS) -o $@

flash: $(ELF)
	$(OPENOCD) \
	    -f interface/stlink.cfg \
	    -f target/stm32f1x.cfg \
	    -c "program $(ELF) verify reset exit"

erase:
	$(OPENOCD) \
	    -f interface/stlink.cfg \
	    -f target/stm32f1x.cfg \
	    -c "init" \
	    -c "reset halt" \
	    -c "flash erase_sector 0 0 last" \
	    -c "reset" \
	    -c "exit"

clean:
	rm -f $(ELF) $(ELF).map

.PHONY: build flash erase clean

