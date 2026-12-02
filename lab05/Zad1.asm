; nasm -f elf32 Zad1.asm -o Zad1.o && g++ -m32 -no-pie Zad1.cpp Zad1.o -o Zad1 && ./Zad1

; extern "C" double wartosc(double a, double b, double c, double d, double x);
; y=ax^3+bx^2+cx+d
section .text
global wartosc

wartosc:
    fld qword [esp+4]     
    fld qword [esp+12]    
    fld qword [esp+20]   
    fld qword [esp+28]    
    fld qword [esp+36] ; STO = x, ST1 = d, ST2 = c, ST3 = b, ST4 = a

    fmul st4, st0
    fmul st4, st0
    fmul st4, st0

    fmul st3, st0        
    fmul st3, st0 

    fmulp st2, st0 ; ST0=d, ST1=c*x, ST2=b*x^2, ST3=a*x^3
    faddp st1             
    faddp st1            
    faddp st1            

    ret
    