set verbose off

break *0x4018b7
commands 1
    set $rax = 1
    continue
end
run
quit
