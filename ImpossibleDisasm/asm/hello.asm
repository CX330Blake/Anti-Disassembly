section .data
    msg: db "Hello, world!", 10
    msg_len equ $ - msg

global _start

section .text
    _start:
        db 0x66, 0xB8, 0xEB, 0x05, 0x31, 0xC0, 0x74, 0xFA, 0xE8

    real_code:
        mov eax, 4          ; sys_write
        mov ebx, 1          ; stdout
        mov ecx, msg
        mov edx, msg_len
        int 0x80

        ; exit
        mov eax, 1
        xor ebx, ebx
        int 0x80


