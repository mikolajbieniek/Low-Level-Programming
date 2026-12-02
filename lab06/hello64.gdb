set verbose off

break *0x401017
commands 1
    set $esi = 0x402000
    set $edx = 13
    set $edi = 1
    continue
end
run
quit

# Dump of assembler code for function stop:
#    0x0000000000401000 <+0>:     mov    eax,0x1
# => 0x0000000000401005 <+5>:     mov    edi,0x1
#    0x000000000040100a <+10>:    mov    esi,0xd
#    0x000000000040100f <+15>:    mov    rdi,QWORD PTR ds:0x402000
#    0x0000000000401017 <+23>:    syscall
#    0x0000000000401019 <+25>:    mov    eax,0x3c
#    0x000000000040101e <+30>:    mov    edi,0x0
#    0x0000000000401023 <+35>:    syscall
# End of assembler dump.
# gdb -q -x hello64.gdb ./hello64
