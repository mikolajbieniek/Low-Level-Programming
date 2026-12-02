; nasm -f elf32 Zad2.asm -o Zad2.o && g++ -m32 -no-pie Zad2.cpp Zad2.o -o Zad2 && ./Zad2

; extern void prostopadloscian( float a, float b, float c, float * objetosc, float * pole);
; V = a*b*c, P = 2*(ab+ac+bc) = 2*(ab + c(a+b)
section .text
global prostopadloscian

prostopadloscian:
    fld dword [esp+4]     
    fld dword [esp+8]     
    fld dword [esp+12]    
    fld st0               ; ST0=c, ST1=c, ST2=b, ST3=a
    
    fmul st0, st2         ; c*b
    fmul st0, st3         ; ST0=V, ST1=c, ST2=b, ST3=a

    mov eax, [esp+16]    
    fstp dword [eax]      

    fxch st2              ; ST0=a, ST1=b, ST2=c, 
    fld st0               ; ST0=a, ST1=a, ST2=b, ST3=c
    fadd st0, st2         ; ST0=a+b, ST1=a, ST2=b, ST3=c
    fmulp st3             ; ST0=a, ST1=b, ST2=c(a+b)
    fmulp st1             ; ST0=ab, ST1=c(a+b)
    faddp st1             
    fadd st0, st0         ; ST0=2*(ab+c(a+b)),

    mov eax, [esp+20]     
    fstp dword [eax]    
  
    ret
