; nasm -f elf64 Zad1.asm -o Zad1.o && g++ -no-pie Zad1.cpp Zad1.o -o Zad1 && ./Zad1

section .text
global _Z6rotateji
global _Z6rotatehi

; unsigned int rotate(unsigned int x, int n): x, n - 4 bytes
_Z6rotateji:
    mov eax, edi
    mov cl, sil
    rol eax, cl
    ret

; unsigned char rotate(unsigned char x, int n): x - 1 bytes, n - 4 bytes
_Z6rotatehi:
    mov al, dil
    mov cl, sil
    rol al, cl
    ret

