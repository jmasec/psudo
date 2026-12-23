# Toolchain
LLVM_DIR := $(shell brew --prefix llvm)/bin

CC      := $(LLVM_DIR)/clang
LD      := ld.lld
OBJCOPY := $(LLVM_DIR)/llvm-objcopy
OBJDUMP := $(LLVM_DIR)/llvm-objdump
READELF := $(LLVM_DIR)/llvm-readelf
NM      := $(LLVM_DIR)/llvm-nm

# Emulator
QEMU := qemu-system-aarch64

# Target architecture
TARGET := aarch64-none-elf
CPU    := cortex-a72

# Compiler and assembler flags
ARCHFLAGS := --target=$(TARGET) -mcpu=$(CPU)
ASFLAGS   := $(ARCHFLAGS) -g
CFLAGS    := $(ARCHFLAGS) -ffreestanding -g -Wall -Wextra

# Linker flags
LDFLAGS := -T linker.ld

kernel.img: kernel.elf
	$(OBJCOPY) -O binary $< $@

kernel.elf: linker.ld boot.o kernel.o
	$(LD) -T $< $(filter-out $<, $^) -o $@

boot.o: boot.S
	$(CC) $(ASFLAGS) -c $< -o $@

kernel.o: kernel.c
	$(CC) $(ASFLAGS) -c $< -o $@

.PHONY: clean
clean:
	rm -f *.o *.img *.elf