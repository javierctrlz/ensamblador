ideal
dosseg
model small
stack 256

dataseg
    codsal  db  0
    dato1   dd  ?
    dato2   dd  ?
    dato3   dd  ?
    dato4   dd  ?
    resul   dd  ?

codeseg
inicio:
    mov ax, @data
    mov ds, ax

    xor ax, ax
    xor dx, dx
    mov ax, [word dato1]
    mov dx, [word dato1 + 2]
    add ax, [word dato2]
    adc dx, [word dato2 + 2]
    add ax, [word dato3]
    adc dx, [word dato3 + 2]
    add ax, [word dato4]
    adc dx, [word dato4 + 2]

    mov [word resul], ax
    mov [word resul + 2], dx


salir:
    mov ah, 04Ch
    mov al, [codsal]
    int 21h
end inicio