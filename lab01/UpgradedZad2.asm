; Program w NASM dla systemu Linux x86-64
; Kompilacja: nasm -f elf64 UpgradedZad2.asm -o build/UpgradedZad2.o
; Linkowanie: ld build/UpgradedZad2.o -o build/UpgradedZad2
; Uruchomienie: ./build/UpgradedZad2
; Wszystko w jednej komendzie:
; mkdir -p build && nasm -f elf64 UpgradedZad2.asm -o build/UpgradedZad2.o && ld build/UpgradedZad2.o -o build/UpgradedZad2 && ./build/UpgradedZad2

section .bss:
    bufor resb 3

section .text:
global _start
_start:
    mov rax, 0
    mov rdi, 0
    mov rsi, bufor
    mov rdx, 3
    syscall

    cmp byte [bufor], '-'
    jne .x_dodatnia

    mov r8b, [bufor + 1]
    sub r8b, '0'
    neg r8b     
    jmp .dalej

    .x_dodatnia:
        mov r8b, [bufor]
        sub r8b, '0'

    .dalej:
        mov rax, 0
        mov rdi, 0
        mov rsi, bufor
        mov rdx, 3
        syscall

        cmp byte [bufor], '-'
        jne .y_dodatnia

        mov r9b, [bufor + 1]
        sub r9b, '0'
        neg r9b
        jmp .mnozenie

    .y_dodatnia:
        mov r9b, [bufor]
        sub r9b, '0'

    .mnozenie:
        mov al, r8b
        imul r9b

        xor r10, r10

        cmp ax, 0
        jge .konwersja

        mov byte [bufor], '-'
        neg ax
        inc r10

    .konwersja:
        mov bl, 10
        div bl

        cmp al, 0
        je .jednosci

        add al, '0'
        mov [bufor + r10], al
        inc r10

    .jednosci:
        add ah, '0'
        mov [bufor + r10], ah
        inc r10

    .wyswietl:
        mov rax, 1
        mov rdi, 1
        mov rsi, bufor
        mov rdx, r10
        syscall

        mov rax, 60
        mov rdi, 0
        syscall



