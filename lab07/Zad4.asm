; nasm -f elf64 Zad4.asm -o Zad4.o && g++ -no-pie Zad4.cpp Zad4.o -o Zad4 && ./Zad4

; Cały obiekt fatura zajmuję 4x4bajtów = 16 bajtów
; Obiekt klasy Faktura przekazywany do funkcji podatek przez wartość 
; zostanie pocięty na kawałki 8 bajtowe: pierwszy trafi do RDI, drugi do XMM0 (xmm ma 16 bajtów)
; Pierwszy do RDI, bo jest integer i float, ale integer ma pierwszeństwo więc trafią do RDI, a nie XMM
; ID jako pierwsze więc trafia do dolnych 32 bitów RDI, a obrot do górych 32 bitów RDI

section .data
    format db "Faktura %d : obrot %f podatek %f", 10, 0
    
section .text
    global podatek
    global wypisz
    extern printf

podatek:
    enter 16,0 

    mov [rbp - 16], rdi
    movq [rbp - 8], xmm0

    movss xmm1, [rbp - 12] 
    subss xmm1, [rbp - 8] 
    mulss xmm1, [rbp - 4] 
    movss xmm0, xmm1

    leave 
    ret

; printf("Faktura %d : obrot %f podatek %f\n", f.id, f.obrot, podatek(f));
wypisz:
    enter 16, 0

    mov [rbp - 8], rdi 
    movq xmm0, [rdi + 8] 
    mov rdi, [rdi] 
    call podatek  
    cvtss2sd xmm1, xmm0

    mov rax, [rbp - 8]
    movss xmm0, [rax + 4] 
    cvtss2sd xmm0, xmm0 
    mov esi, [rax]           
    mov rdi, format
    mov al, 2              
    call printf

    leave
    ret
