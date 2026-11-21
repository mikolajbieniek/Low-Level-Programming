; KOMPILACJA:
; nasm -f elf32 Zad3.asm -o Zad3.o
; gcc -m32 -no-pie Zad3.c Zad3.o -o Zad3

; URUCHOMIENIE:
; ./Zad3

; KOMPILACJA I URUCHOMIENIE (jedna komenda):
; nasm -f elf32 Zad3.asm -o Zad3.o && gcc -m32 -no-pie Zad3.c Zad3.o -o Zad3 && ./Zad3

BITS 32

section .text
    global sortuj

sortuj:
    enter 0, 0
    push ebx
    push esi
    
    mov eax, [ebp+8]     ; adres x
    mov ebx, [ebp+12]    ; adres y
    mov ecx, [ebp+16]     ; adres z

    mov edx, [eax] ; wartosc x
    mov esi, [ebx] ; wartosc y

    cmp edx, esi
    jge dalej

    mov [eax], esi 
    mov [ebx], edx 

dalej:
    mov edx, [ebx] ; wartosc y
    mov esi, [ecx] ; wartosc z 

    cmp edx, esi
    jge dalej1

    mov [ecx], edx
    mov [ebx], esi

dalej1:
    mov edx, [eax]       ; wartosc x
    mov esi, [ebx]       ; wartosc y

    cmp edx, esi
    jge koniec

    mov [eax], esi       
    mov [ebx], edx      

koniec:
    pop esi
    pop ebx
    leave
    ret
    