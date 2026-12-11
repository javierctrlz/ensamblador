ideal
dosseg
model small
stack 256

dataseg
    codsal  db  0
    dato   dw  ?
    pares    db  ?
    nones  db  ?

codeseg
inicio:
    mov ax, @data
    mov ds, ax

    xor ax, ax
    mov ax, [dato]
    shr ax, 1d
    rcr [pares], 1d
    shr ax, 1d
    rcr [nones], 1d
    shr ax, 1d
    rcr [pares], 1d
    shr ax, 1d
    rcr [nones], 1d
    shr ax, 1d
    rcr [pares], 1d
    shr ax, 1d
    rcr [nones], 1d
    shr ax, 1d
    rcr [pares], 1d
    shr ax, 1d
    rcr [nones], 1d
    shr ax, 1d
    rcr [pares], 1d
    shr ax, 1d
    rcr [nones], 1d
    shr ax, 1d
    rcr [pares], 1d
    shr ax, 1d
    rcr [nones], 1d
    shr ax, 1d
    rcr [pares], 1d
    shr ax, 1d
    rcr [nones], 1d
    shr ax, 1d
    rcr [pares], 1d
    shr ax, 1d
    rcr [nones], 1d

salir:
    mov ah, 04Ch
    mov al, [codsal]
    int 21h
end inicio