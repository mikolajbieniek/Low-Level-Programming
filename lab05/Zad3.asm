; nasm -f elf32 Zad3.asm -o Zad3.o && g++ -m32 -no-pie Zad3.cpp Zad3.o -o Zad3 && ./Zad3

; extern "C" long double iloczyn_skalarny(int n, long double * x, long double * y);
section .text
global iloczyn_skalarny

iloczyn_skalarny:
    push ebx    
    mov ecx, [esp+8]
    mov eax, [esp+12]
    mov ebx, [esp+16]

    fldz 
    .petla:
        cmp ecx, 0
        je .koniec

        dec ecx
        imul edx, ecx, 12
        fld tword [eax+edx]
        fld tword [ebx+edx]

        fmulp st1 
        faddp st1

        jmp .petla
        
    .koniec:
        pop ebx
        ret
