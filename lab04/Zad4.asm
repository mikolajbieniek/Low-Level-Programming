; KOMPILACJA:
; nasm -f elf32 Zad4.asm -o Zad4.o
; gcc -m32 -no-pie Zad4.c Zad4.o -o Zad4

; URUCHOMIENIE:
; ./Zad4

; KOMPILACJA I URUCHOMIENIE (jedna komenda):
; nasm -f elf32 Zad4.asm -o Zad4.o && gcc -m32 -no-pie Zad4.c Zad4.o -o Zad4 && ./Zad4

BITS 32

section .text
    global minmax

minmax:
    enter 0, 0
    push ebx
    push esi

    cmp dword [ebp+12], 0
    jle koniec

    mov ecx, 1               ; licznik elementow
    mov ebx, [ebp+16]        ; ebx = min
    mov edx, ebx             ; edx = max

petla:
    cmp ecx, [ebp+12]        ; ebp + 12 = N
    jge zapis

    mov esi, [ebp+16 + ecx*4]  

    cmp esi, ebx
    jge sprawdz_max
    mov ebx, esi

sprawdz_max:
    cmp esi, edx
    jle kolejny
    mov edx, esi

kolejny:
    inc ecx
    jmp petla

zapis:
    mov eax, [ebp+8]
    mov [eax], ebx          
    mov [eax+4], edx       

koniec:
    pop esi
    pop ebx
    leave
    ret 
