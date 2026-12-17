;nasm -f elf64 Zad2.asm -o Zad2.o && nasm -f elf64 Zad3.asm -o Zad3.o && nasm -f elf64 Zad4.asm -o Zad4.o && g++ -no-pie Zad4.cpp Zad2.o Zad3.o Zad4.o -o Zad4 && ./Zad4

section .text
global _ZplRK6BigIntS1_
global _ZmiRK6BigIntS1_
extern _ZN6BigIntC1Ej

; BigInt operator+(const BigInt & a, const BigInt & b)
; rdi = adres wyniku, rsi = adres a, rdx = adres b
_ZplRK6BigIntS1_:
    push rdi
    push rsi
    push rdx

    mov esi, [rsi] ; Zakładamy że a i b są tych samych rozmiarow
    call _ZN6BigIntC1Ej 

    pop rdx
    pop rsi
    pop rdi

    mov rax, rdi     
    mov ecx, [rsi]   

    mov rdi, [rdi + 8]  
    mov rsi, [rsi + 8]  
    mov rdx, [rdx + 8]  

    cmp ecx, 0
    je .koniec

    xor r9, r9
    clc ; CF = 0

.petla:
    mov r8d, [rsi + r9 * 4] ; a[i]
    adc r8d, [rdx + r9 * 4] ; + b[i] + CF
    mov [rdi + r9 * 4], r8d 

    inc r9
    dec ecx             
    jnz .petla

.koniec:
    ret                

; BigInt operator-(const BigInt & a, const BigInt & b)
; rdi = adres wyniku, rsi = adres a, rdx = adres b
_ZmiRK6BigIntS1_:
    push rdi
    push rsi
    push rdx

    mov esi, [rsi]
    call _ZN6BigIntC1Ej

    pop rdx
    pop rsi
    pop rdi

    mov rax, rdi        
    mov ecx, [rsi]      

    mov rdi, [rdi + 8]  
    mov rsi, [rsi + 8]  
    mov rdx, [rdx + 8]   

    cmp ecx, 0
    je .koniec

    xor r9, r9
    clc                 

.petla:
    mov r8d, [rsi + r9 * 4] ; a[i]
    sbb r8d, [rdx + r9 * 4] ; + b[i] i CF
    mov [rdi + r9 * 4], r8d ; wynik[i]

    inc r9
    dec ecx
    jnz .petla

.koniec:
    ret
