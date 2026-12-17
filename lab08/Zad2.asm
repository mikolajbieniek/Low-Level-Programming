; nasm -f elf64 Zad2.asm -o Zad2.o && g++ -no-pie Zad2.cpp Zad2.o -o Zad2 && ./Zad2

section .text
global _Z6kopiujPjS_j
global _Z5zerujPjj

; void kopiuj (unsigned int *cel, unsigned int *zrodlo, unsigned int n): 3 x 4 bytes
; rdi = cel, rsi = zrodlo, rdx = n
_Z6kopiujPjS_j:
    cld            
    mov ecx, edx
    rep movsd 
    ret

; void zeruj(unsigned int *tablica, unsigned int n)
; rdi = tablica, esi = n
_Z5zerujPjj:
    cld
    mov ecx, esi
    xor eax, eax
    rep stosd 
    ret

