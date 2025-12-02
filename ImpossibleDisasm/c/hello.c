#include <stdio.h>
#define IMPOSSIBLE_DISASM()   \
	__asm__ __volatile__( \
		".byte 0x66, 0xB8, 0xEB, 0x05, 0x31, 0xC0, 0x74, 0xFA, 0xE8");

int main()
{
	IMPOSSIBLE_DISASM();
	printf("Hello, world\n");
}
