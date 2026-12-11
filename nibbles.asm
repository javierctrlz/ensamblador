ideal
dosseg
model small
stack 256

dataseg
    codsal  db  0
    dato   db  ?
    resul    db  ?

codeseg
inicio:
    mov ax, @data
    mov ds, ax

    xor ax, ax
    mov ah, [dato]
    mov cl, 4d
    ror ah, cl
    shr al, cl
    add ah, al
    mov [resul], ah

salir:
    mov ah, 04Ch
    mov al, [codsal]
    int 21h
end inicio