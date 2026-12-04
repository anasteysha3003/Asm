.data
    a dd 5
    b dd 2
    c dd 10
.data?
    t dd ?
    t2 dd ?
.code
main PROC
    xor eax, eax
    mov eax, 4
    cdq
    idiv c 
    mov t, eax
    xor eax, eax
    mov eax, 3
    imul a 
    add eax, t
    mov t, eax
    xor eax, eax
    mov eax, c
    cdq
    idiv a 
    sub eax, b
    sub eax, 1
    mov t2, eax
    mov eax, t
    cdq
    idiv t2
    ret
main ENDP
END