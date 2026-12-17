; nasm -f elf64 Zad2.asm -o Zad2.o && g++ -no-pie Zad2.cpp Zad2.o -o Zad2 && ./Zad2

section .text
global wartosc

wartosc:
    ; EDI = n, XMM0 = a, XMM1 = b, XMM2 = x
    mov eax, 1

    cmp edi, 0
    je .case_n_0

    mulsd xmm0, xmm2 
    addsd xmm0, xmm1

    cmp edi, 1
    je .koniec

    movsd xmm3, xmm0
    mov edx, edi

    cmp edx, 0
    jge .nie_negujemy
    neg edx

.nie_negujemy:
    mov ecx, 1

.petla:
    cmp ecx, edx
    je .dalej

    mulsd xmm0, xmm3
    inc ecx
    jmp .petla

.dalej:
    cmp edi, 0
    jg .koniec

    cvtsi2sd xmm1, eax
    divsd xmm1, xmm0
    movsd xmm0, xmm1
    jmp .koniec

.case_n_0:
    cvtsi2sd xmm0, eax

.koniec:
    ret
    