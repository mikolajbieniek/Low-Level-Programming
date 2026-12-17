; nasm -f elf64 Zad3.asm -o Zad3.o && g++ -no-pie Zad3.cpp Zad3.o -o Zad3 && ./Zad3

section .text
global iloczyn

iloczyn:
    pop r11

    push r9
    push r8
    push rcx
    push rdx
    push rsi

    mov eax, 1
    xor ecx, ecx

.petla:
    cmp ecx, edi
    jge .koniec

    imul eax, dword [rsp + rcx*8]
    inc ecx
    jmp .petla

.koniec:
    add rsp, 40 
    push r11
    ret
