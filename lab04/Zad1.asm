; KOMPILACJA:  plik źródłowy Zad1.asm
; nasm -o Zad1.obj -felf Zad1.asm
; gcc -m32 -no-pie Zad1.obj -o Zad1

; KOMPILACJA I URUCHOMIENIE:
; nasm -f elf32 Zad1.asm -o Zad1.obj && gcc -m32 -no-pie Zad1.obj -o Zad1 && ./Zad1

BITS 32
section .data
    input_fmt db "%d%d", 0
    output_fmt db "%d", 10, 0

section .text
    extern scanf
    extern printf
    global main

main:
    enter 8,0

    lea eax, [ebp - 8]
    push eax

    lea eax, [ebp - 4]
    push eax

    push input_fmt
    call scanf 

    add esp, 12

    cmp dword [ebp-8], 0
    je koniec

    mov eax, [ebp-4]       
    xor edx, edx
    cmp eax, 0             
    jge dzielenie          

    mov edx, -1            

    cmp dword [ebp-8], 0   
    je koniec  
    dzielenie:
        idiv dword [ebp-8] 

    push eax
    push output_fmt
    call printf
    add esp, 8 
    
    koniec:
    xor eax, eax
    leave
    ret
