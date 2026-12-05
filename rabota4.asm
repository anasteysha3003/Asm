.code
main proc
    fld four
    fld c
    fdivp st(1), st(0)
    
    fld three
    fld a
    fmulp st(1), st(0)
    faddp st(1), st(0)
    fld c 
    fld a
    fdivp st(1), st(0)
    fld b
    fsubp st(1), st(0)
    fld one
    fsubp st(1), st(0)
    fdivp st(1), st(0)
    fstp result
    ret
main endp
end