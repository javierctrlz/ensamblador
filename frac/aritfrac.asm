ideal
dosseg
model small

dataseg
    num1   db  ? ;numerador 1
    den1   db  ? ;denominador 1
    num2   db  ? ;numerador 2
    den2   db  ? ;denominador 2
    prod   dw  ?
    n1 dw ?
    n2 dw ?
    max dw ?
   ; dato1 db ? ; variable local
    ;dato2 dw ? ; variable global
codeseg
    public redfrac, addfrac, subfrac, mulfrac, divfrac ; exporta los procedimientos

proc minc
    mov [n2],ax
    mov [n1],dx
    mov ax, [n2] ;Nota: El número más grande siempre va en n2
    mov dx, [n1] ;Muevo los valores a sus registros correspondientes
    cmp ax, 0
    je n2cero
    cmp dx, 0
    je n1cero
    cmp dx, ax
    ja n2mayor
    cmp ax, 0 ;Comparo si alguno de los dos es cero para evitar dividir entre cero
    mov bx, dx
    xor dx, dx
    div bx  ;Hago la primer divisón fuera del ciclo, divido bx / dx:ax
    cmp dx, 0 ;Comparo si por alguna razón los 2 números son iguales es decir mcd(120,120) = 120 y salto a mcd
    je mcd
ciclo:
    mov ax, bx ;el divisor que está en bx pasa a ser el nuevo dividendo
    mov bx, dx ;el residuo pasa a ser el nuevo divisor
    xor dx, dx ;limpio dx para que no tenga ningún valor aparte de cero
    div bx  ;Hago la división
    cmp dx, 0 ;Comparo si el residuo es cero, si es así quiere decir que encontré el mcd
    je mcm ; brinco a mcd en ese caso
    jmp ciclo
mcd:
    mov ax, bx
    ret
mcm:
    mov cx, [n1]
    mov ax, [n2]
    mul cx
    div bx
    xor dx, dx
    ret
n1cero:
    mov ax, [n2]
    ret
n2cero:
    mov ax, [n1]
    ret
n2mayor:
    cmp ax, 0 ;Comparo si alguno de los dos es cero para evitar dividir entre cero
    je n1cero
    cmp dx, 0
    je n2cero
    mov bx, dx
    xor dx, dx
    div bx  ;Hago la primer divisón fuera del ciclo, divido bx / dx:ax
    cmp dx, 0 ;Comparo si por alguna razón los 2 números son iguales es decir mcd(120,120) = 120 y salto a mcd
    je mcd
    jmp ciclo
    ret
endp minc

proc maxd
    mov [n2],ax
    mov [n1],dx
    mov ax, [n2] ;Nota: El número más grande siempre va en n2
    mov dx, [n1] ;Muevo los valores a sus registros correspondientes
    cmp ax, 0
    je n2cero2
    cmp dx, 0
    je n1cero2
    cmp dx, ax
    ja n2mayor2
    cmp ax, 0 ;Comparo si alguno de los dos es cero para evitar dividir entre cero
    mov bx, dx
    xor dx, dx
    div bx  ;Hago la primer divisón fuera del ciclo, divido bx / dx:ax
    cmp dx, 0 ;Comparo si por alguna razón los 2 números son iguales es decir mcd(120,120) = 120 y salto a mcd
    je mcd2
ciclo2:
    mov ax, bx ;el divisor que está en bx pasa a ser el nuevo dividendo
    mov bx, dx ;el residuo pasa a ser el nuevo divisor
    xor dx, dx ;limpio dx para que no tenga ningún valor aparte de cero
    div bx  ;Hago la división
    cmp dx, 0 ;Comparo si el residuo es cero, si es así quiere decir que encontré el mcd
    je mcd2 ; brinco a mcd en ese caso
    jmp ciclo2
mcd2:
    mov ax, bx
    ret
n1cero2:
    mov ax, [n2]
    ret
n2cero2:
    mov ax, [n1]
    ret
n2mayor2:
    cmp ax, 0 ;Comparo si alguno de los dos es cero para evitar dividir entre cero
    je n1cero2
    cmp dx, 0
    je n2cero2
    mov bx, dx
    xor dx, dx
    div bx  ;Hago la primer divisón fuera del ciclo, divido bx / dx:ax
    cmp dx, 0 ;Comparo si por alguna razón los 2 números son iguales es decir mcd(120,120) = 120 y salto a mcd
    je mcd2
    jmp ciclo2
ret
endp maxd


proc redfrac
    push ax ;guardamos en la pila el denominador
    push dx ;guardamos en la pila el numerador
    call maxd
    mov [max],ax
divid:
    xor bx,bx
    xor ax,ax
    pop bx ;recupèramos el denominador
    pop ax ;recuperamos el numerador

    div [max] ;diviimos el numerador entre el maximo
    push ax ;guardamos el numerador reducido en la pila
    mov ax,bx ;movemos en denominador a ax
    div [max] ;dividimos el denominador entre el maximo
    push ax ;guardamos el denominador reducido en la pila
    pop dx;recuperamos en dx el denominador reducido
    pop ax ;recumeramos en ax el denominador reducido
    ret
endp redfrac

proc addfrac
    mul cl
    mov [prod], ax
    mov al, dl
    mul bl
    add [prod], ax
    mov al, dl
    mul cl
    mov dx, ax
    xor ax, ax
    mov ax, [prod]
red:
    call redfrac
    ret
endp addfrac 

proc subfrac
    mul cl
    mov [prod], ax
    mov al, dl
    mul bl
    sub [prod], ax
    mov al, dl
    mul cl
    mov dx, ax
    xor ax, ax
    mov ax, [prod]

    call redfrac ;llamamos al procedimiento que realiza la reduccion
    ret
endp subfrac 

proc mulfrac
    mul bl ;multiplicamos el numerador 1 x numerador 2
    mov [prod], ax ;guardamos ese resultado en prod
    mov al,dl ;movemos el denominador 1 a ax
    mul cl ;Multiplicamos denominador 1 x denominador 2
    mov dx,ax ;movemos el resutado de multiplicar den1 x den2 a dx
    mov ax,[prod] ;movemos el resultado de multiplicar num1 x num2 a ax

    call redfrac ;llamamos al procedimiento que realiza la reduccion
    ret
endp mulfrac

proc divfrac
    mul cl ;multiplicamos el numerador 1 x denominador 2
    mov [prod], ax ;guardamos ese resultado en prod
    mov al, dl ;movemos el denominador 1 a ax
    mul bl ;Multiplicamos denominador 1 x numerador 2
    mov dx,ax ;movemos el resutado de multiplicar den1 x num2 a dx
    xor ax, ax
    mov ax,[prod] ;movemos el resultado de multiplicar num1 x den2 a ax

    call redfrac ;llamamos al procedimiento que realiza la reduccion
    ret
endp divfrac

end