; nasm -f elf32 Zad4.asm -o Zad4.o && g++ -m32 -no-pie Zad4.cpp Zad4.o -o Zad4 && ./Zad4
; extern "C" void tablicuj(double a, double b, double P, double Q,
;                          double xmin, double xmax, int k, double *wartosci);
; y = a*sin(P*2*pi*x)^2 + b*sin(Q*2*pi*x)^2
section .text
global tablicuj

tablicuj:
    mov ecx, [esp+52]     ; k
    cmp ecx, 2
    jl .koniec
    dec ecx               ; k-1

    mov edx, [esp+56]     ; adres tablicy

    fldpi
    fadd st0, st0         

    fld qword [esp+4]     
    fld qword [esp+12]   
    fld qword [esp+20]    
    fld qword [esp+28]    
    fld qword [esp+36]    
    fld qword [esp+44]    ; ST0=xmax, ST1=xmin, ST2=Q, ST3=P, ST4=b, ST5=a, ST6=2*pi

    fsub st0, st1         ; ST0=xmax-xmin
    push ecx
    fild dword [esp]       ; ST0 = k-1
    add esp, 4

    fdivp st1, st0        ; ST0=(xmax-xmin)/(k-1), ST1=xmin, ST2=Q, ST3=P, ST4=b, ST5=a, ST6=2*pi
    fstp st1              ; ST0=(xmax-xmin)/(k-1), ST1=Q, ST2=P, ST3=b, ST4=a, ST5=2*pi

    xor eax, eax          

.petla:
    cmp eax, ecx
    je .ostatni

    push eax
    fild dword [esp]      ; ST0=i
    add esp, 4

    fmul st0, st1         ; ST0=i*(xmax-xmin)/(k-1)
    fadd qword [esp+36]   ; ST0=xmin+i*(xmax-xmin)/(k-1) = x
    jmp .oblicz

.ostatni:
    fld qword [esp+44]    ; ST0=xmax

.oblicz:
    ; ST0=x, ST1=(xmax-xmin)/(k-1), ST2=Q, ST3=P, ST4=b, ST5=a, ST6=2*pi
    fmul st0, st6         ; ST0=2*pi*x
    fld st0               ; ST0=2*pi*x, ST1=2*pi*x, ST2=(xmax-xmin)/(k-1), ST3=Q, ST4=P, ST5=b, ST6=a, ST7=2*pi

    fmul st0, st4         ; ST0=P*2*pi*x
    fsin
    fmul st0, st0
    fmul st0, st6         ; ST0=a*sin(P*2*pi*x)^2

    fxch st1              ; ST0=2*pi*x, ST1=a*sin(P*2*pi*x)^2
    fmul st0, st3         ; ST0=Q*2*pi*x
    fsin
    fmul st0, st0
    fmul st0, st5         ; ST0=b*sin(Q*2*pi*x)^2

    faddp st1, st0        ; ST0 = y = a*sin(P*2*pi*x)^2 + b*sin(Q*2*pi*x)^2
    fstp qword [edx+eax*8]

    inc eax
    cmp eax, ecx
    jle .petla

    fstp st0
    fstp st0
    fstp st0
    fstp st0
    fstp st0
    fstp st0

.koniec:
    ret
