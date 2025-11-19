CC      = arm-none-eabi-gcc
OBJCOPY = arm-none-eabi-objcopy
CFLAGS  = -mcpu=cortex-m3 -mthumb -O0 -Wall -nostdlib -nostartfiles

TARGET = main
SRC    = main.c startup.s
LD     = stm32f103.ld

all: $(TARGET).bin

$(TARGET).elf: $(SRC) $(LD)
	$(CC) $(CFLAGS) -T $(LD) $(SRC) -o $(TARGET).elf

$(TARGET).bin: $(TARGET).elf
	$(OBJCOPY) -O binary $(TARGET).elf $(TARGET).bin

flash: $(TARGET).bin
	st-flash write $(TARGET).bin 0x08000000

clean:
	rm -f *.o *.elf *.bin
