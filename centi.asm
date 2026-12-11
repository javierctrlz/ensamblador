ideal
dosseg
model small
stack 256

dataseg
    codsal  db  0
    centi   dw  ?
    fahr    dw  ?

codeseg
inicio:
    mov ax, @data
    mov ds, ax

    xor ax, ax
    mov al, 9d
    cbw
    imul [centi]
    mov [fahr], 5d
    idiv [fahr]
    mov [fahr], ax
    add [fahr], 32d

salir:
    mov ah, 04Ch
    mov al, [codsal]
    int 21h
end inicio