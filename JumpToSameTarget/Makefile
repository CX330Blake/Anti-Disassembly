ASM     = nasm
ASMFLAGS= -f elf32

LD      = ld
LDFLAGS = -m elf_i386

TARGET  = hello
OBJ     = hello.o

all: $(TARGET)

$(OBJ): hello.asm
	$(ASM) $(ASMFLAGS) -o $@ $<

$(TARGET): $(OBJ)
	$(LD) $(LDFLAGS) -o $@ $^

clean:
	rm -f $(TARGET) $(OBJ)

.PHONY: all clean

