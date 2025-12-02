ASM     = nasm
ASMFLAGS= -f elf32

LD      = ld
LDFLAGS = -m elf_i386

TARGET  = hello

all: $(TARGET)

$(TARGET): hello.asm
	$(ASM) $(ASMFLAGS) -o hello.tmp.o $<
	$(LD) $(LDFLAGS) -o $@ hello.tmp.o
	rm hello.tmp.o

clean:
	rm -f $(TARGET)

