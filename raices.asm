ideal
dosseg
model small
stack 256

dataseg
    codsal  db  0
    ; Mis variables {
    limite  dd  205
    acum    dd  0
    raiz    dw  0
    ;}

codeseg
inicio:
    mov ax, @data
    mov ds, ax
    
    ; ###### MI CODIGO ####### {
    ; Tendremos que ir calculando cada cuadrado e irlos sumando
    ; Cada vez que los sumemos, debemos ver si no se paso del 'limite'
    ; Cuando si se pase, sabremos que 'n' es igual a el numero anterior
    
    ciclo:
        ; operaciones arit
        mov ax, [raiz]
        mul [raiz]

        add [word acum], ax
        adc [word acum + 2], dx

        ; comparacion
        mov ax, [word acum + 2]
        cmp ax, [word limite + 2]
        jb repetir ; dx (y por lo tanto 'acum') es menor que la mas significativa de 'limite'
        cmp ax, [word limite + 2]
        ja encontrado    ; dx (y por lo tanto 'acum') es mayor que la mas significativa de 'limite'
        jmp cmp2 ; dx es igual a la mas significativa de 'limite'
        encontrado:
            dec [raiz]
            dec [raiz]
            jmp fin_ciclo
        repetir:
            inc [raiz]
            jmp ciclo
        cmp2:
            mov ax, [word acum]
            cmp ax, [word limite]
            ja encontrado ; ax es mayor que la menos significativa de 'limite'
            jmp repetir   ; 'acum' es menor o igual a 'limite'
    jmp ciclo
fin_ciclo:
    ; } 
    mov ax, [raiz]

salir:
    mov ah, 04Ch
    mov al, [codsal]
    int 21h
    end inicio