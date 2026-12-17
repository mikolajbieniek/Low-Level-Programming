; nasm -f elf64 Zad1.asm -o Zad1.o && g++ -no-pie Zad1.cpp Zad1.o -o Zad1 && ./Zad1

section .data
section .text
    global suma

suma:
    ;edi = n, rsi = *tab, [rsp] = adres powrotu
    xor ecx, ecx
    xor eax, eax

    .petla:
        cmp ecx, edi
        je .koniec
        add eax, [rsi + rcx*4]
        inc ecx
        jmp .petla

    .koniec:
        ret
    