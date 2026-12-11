ideal
dosseg
model small
stack 256

dataseg
codsal db 0
numA db ? 
denA db ? 
numB db ? 
denB db ? 
numC db ? 
denC db ? 
numR db ? 
denR db ? 
numt db ?
dent db ?

codeseg
    extrn redfrac : proc, addfrac : proc, subfrac : proc, mulfrac : proc, divfrac : proc; importa proc2

inicio:
    mov ax, @data ; Inicializa el segmento
    mov ds, ax ; de datos
    xor ax, ax

AmasB:
    xor ax,ax
    xor dx,dx
    mov al, [numA]
    mov dl, [denA]
    mov bl, [numB]
    mov cl, [denB]
    call addfrac
    mov [numt], al
    mov [dent], dl
CmenA:
    xor ax,ax
    xor dx,dx
    mov al, [numC]
    mov dl, [denC]
    mov bl, [numA]
    mov cl, [denA]
    call subfrac

mult:
    mov bl,[numt]
    mov cl, [dent]
    xchg ax,bx
    xchg dx,cx

    call mulfrac
    mov [numt], al
    mov [dent], dl

BmasC:
    xor ax,ax
    xor dx,dx
    mov al, [numB]
    mov dl, [denB]
    mov bl, [numC]
    mov cl, [denC]

    call addfrac

divid:
    mov bl,[numt]
    mov cl, [dent]
    xchg ax,bx
    xchg dx,cx

    call divfrac
    mov [numR], al
    mov [denR], dl

salir:
    mov ah, 04Ch
    mov al, [codsal]
    int 21h

end inicio