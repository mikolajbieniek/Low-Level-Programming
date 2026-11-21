; KOMPILACJA:
; nasm -f elf32 Zad2.asm -o Zad2.o
; gcc -m32 -no-pie Zad2.c Zad2.o -o Zad2

; URUCHOMIENIE:
; ./Zad2

; KOMPILACJA I URUCHOMIENIE (jedna komenda):
; nasm -f elf32 Zad2.asm -o Zad2.o && gcc -m32 -no-pie Zad2.c Zad2.o -o Zad2 && ./Zad2

BITS 32

section .text
    global iloczyn

iloczyn:
    enter 0, 0

    mov ecx, [ebp+8]     ; n - liczba elementow
    mov edx, [ebp+12]    ; adres pierwszego elementu tablicy
    mov eax, 1           ; poczatkowy wynik mnozenia

petla:
    cmp ecx, 0
    je koniec

    imul eax, [edx]      ; mnozymy wynik przez element tablicy
    add edx, 4           ; przechodzimy do kolejnego elementu
    dec ecx             ; zmniejszamy licznik
    jmp petla

koniec:
    leave
    ret
    