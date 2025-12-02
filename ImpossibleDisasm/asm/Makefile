# Makefile for hello_obf (multi-level inward-jump obfuscation demo)

NASM        = nasm
LD          = ld

ASM_SRC     = hello.asm
OBJ         = hello.o
BIN         = hello

all: $(BIN)

$(OBJ): $(ASM_SRC)
	$(NASM) \
		-f elf32 \
		-o $(OBJ) \
		$(ASM_SRC)

$(BIN): $(OBJ)
	$(LD) \
		-m elf_i386 \
		-o $(BIN) \
		$(OBJ)

run: $(BIN)
	./$(BIN)

clean:
	rm -f \
		$(OBJ) \
		$(BIN)

.PHONY: \
	all \
	run \
	clean

