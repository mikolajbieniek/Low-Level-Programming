;nasm -f elf64 Zad2.asm -o Zad2.o && nasm -f elf64 Zad3.asm -o Zad3.o && g++ -no-pie Zad3.cpp Zad2.o Zad3.o -o Zad3 && ./Zad3

section .text
global _ZN6BigInt5dodajEj
global _ZN6BigInt6pomnozEj
global _ZN6BigInt14podzielZResztaEj

;class BigInt{  
;  unsigned int rozmiar;  4 bytes
;  unsigned int * dane;   8 bytes 

; int BigInt::dodaj(unsigned int n)
; rdi = adres obiektu BigInt, esi = n
_ZN6BigInt5dodajEj: 
    mov ecx, [rdi]           
    mov rdi, [rdi + 8]  
    add [rdi], esi     

.petla:
    jnc bez_przepelnienia 

    dec ecx 
    cmp ecx, 0
    je przepelnienie

    mov eax, [rdi + 4] 
    add eax, 1 
    mov [rdi + 4], eax 

    pushfq    
    add rdi, 4   
    popfq        
    jmp .petla

; int BigInt::pomnoz(unsigned int n)
; rdi = adres obiektu BigInt, esi = n
_ZN6BigInt6pomnozEj:
    mov ecx, [rdi]      
    mov rdi, [rdi + 8]  
    mov r8d, 0     

.petla:
    cmp ecx, 0
    je .koniec

    mov eax, [rdi]      
    mul esi             ; EDX:EAX = EAX * ESI

    add eax, r8d        
    adc edx, 0          ; edx = edx + 0 + wartosc cf

    mov r8d, edx        ; przeniesnie p = edx (tam jest przeniesienie z mnożenia)
    mov [rdi], eax    

    add rdi, 4          
    dec ecx
    jmp .petla

.koniec:
    cmp r8d, 0
    jne przepelnienie
    jmp bez_przepelnienia

_ZN6BigInt14podzielZResztaEj:
; unsigned int BigInt::podzielZReszta(unsigned int n)
; RDI = adres obiektu BigInt, ; ESI = n
    mov ecx, [rdi]       
    mov rdi, [rdi + 8]   
    mov edx, 0          ; poczatkowa reszta 
    lea rdi, [rdi + rcx * 4 - 4] ; adres ostatniego elementu

.petla:
    cmp ecx, 0
    je .koniec

    mov eax, [rdi]
    div esi             ; dzielimy ostatni element / n, eax = wynik, edx = reszta
    mov [rdi], eax      ; procesor automatycznie uwzględnia poprzednią resztę w kolejnym dzieleniu
    sub rdi, 4
    dec ecx
    jmp .petla

.koniec:
    mov eax, edx   
    ret

przepelnienie:
    mov eax, 1
    ret

bez_przepelnienia:
    mov eax, 0
    ret
    