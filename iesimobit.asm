ideal
dosseg
model small
stack 256

dataseg
    codsal  db  0
    dato    db  ?
    bit db  ?
    resul   db  ?

codeseg
inicio:
    mov ax, @data
    mov ds, ax

    xor ax, ax
    mov ah, [dato]
    mov al, 1
    mov cl, [bit]
    shl al, cl
    xor ah, al
    mov [resul], al

salir:
    mov ah, 04Ch
    mov al, [codsal]
    int 21h
end inicio