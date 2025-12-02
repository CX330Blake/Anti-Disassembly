global _start
section .data
msg:    db "Hello, world!", 10
len:    equ $ - msg

section .text

_start:
    ; --- Anti-disassembly trick start ---
    jz  real_code
    jnz real_code
    db 0xE8  ; fake byte

real_code:
    ; Linux write(1, msg, len)
    mov eax, 4
    mov ebx, 1
    mov ecx, msg
    mov edx, len
    int 0x80

    ; exit(0)
    mov eax, 1
    xor ebx, ebx
    int 0x80

