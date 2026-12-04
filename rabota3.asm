.data
    numbers dword 11, 21, 44, 35, 65, 96, 47, 78
    i dw 0
    count dw 0
.code 
main PROC
    lea rbx, numbers
    mov i, 0
    mov count, 0
    movzx rsi, 7
    mov edx, [rbx+rsi*4] 
    mov ecx, edx 
for_start:
    cmp i, 8
    jnl for_end
    movzx rsi, i
    mov eax, [rbx+rsi*4]
    cmp eax, ecx
    je inc_i 
    inc count
    inc_i:
    inc i
    jmp for_start
for_end:
    ret
main ENDP
END