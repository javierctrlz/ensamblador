ideal
dosseg
model small
stack 256

dataseg
    codsal  db  0
    dato1   dd  ?
    dato2   dd  ?
    resul   dq  ?

codeseg
inicio:
    mov ax, @data
    mov ds, ax

    xor ax, ax
    xor dx, dx
    mov ax, [word dato1 + 0]
    mul [word dato2 + 0]
    mov [word resul + 0], ax
    mov [word resul + 2], dx
    mov ax, [word dato1 + 2]
    mul [word dato2 + 0]
    add [word resul + 2], ax
    adc [word resul + 4], dx
    adc [word resul + 6], 0d
    mov ax, [word dato1 + 0]
    mul [word dato2 + 2]
    add [word resul + 2], ax
    adc [word resul + 4], dx
    adc [word resul + 6], 0d
    mov ax, [word dato1 + 2]
    mul [word dato2 + 2]
    add [word resul + 4], dx
    adc [word resul + 6], 0d

salir:
    mov ah, 04Ch
    mov al, [codsal]
    int 21h
end inicio