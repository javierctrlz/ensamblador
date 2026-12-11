ideal
dosseg
model small
stack 256

dataseg
codsal	db	0
soper	db	50 dup(?) ;Cadena en la que almacenamos la cual vamos a convertir a mayusculas
sresul	db	'Resultado: ', 90 dup(?) ;Mensaje el cual almacenamos con 90 espacios sin asignar para poder concatenar una cadena
aux		db	50 dup(?) ;Cadena auxilia
msg1	db	'Ingresa la operacion aritmetica', 10, 13, 0 ;Cadena con salto de linea y retorno de carro
msger	db	'Error', 10, 13, 0 ;Cadena con salto de linea y retorno de carro

codeseg
extrn aatoi:proc, aitoa:proc, astrcat:proc ;Procedimientos de ASCII_N(aatoi, aatoia) y STRING (astrcat)

inicio:
	mov ax, @data
	mov ds, ax
	mov es, ax

	mov si, offset msg1
	call aputs

	mov di, offset soper ;Colocamos a DI apuntando a nuestra cadena que vamos a llevar a mayusculas
	call agets	; Llenar la cadena(Linea 223)
	mov si, offset soper ;Una vez llena la cadena , se apunta SI a la misma cadena
	call sscan ; Se consiguen los dos valores de la cadena soper (Linea 83)

	cmp cl, '+';Como sscan regresa en cl el valor del signo, lo compara para saber que operacion realizar.
	je sumar
	cmp cl, '-'
	je restar
	cmp cl, '*'
	je multi
	cmp cl, '/'
	jne error ;Si no es alguna de las cuatro operaciones, salta a error

;En este espacio se realiza la division
	cmp bx, 0 ;Comparamos el segundo numero con 0, pues no se puede dividir sobre 0
	je error
	cwd ;Convertimos ax a doble palabra dx:ax
	idiv bx ;Dividimos entre bx
	jmp cont

sumar:
	add ax, bx ;Hacemos la suma de ax y bx
	jmp cont

restar:
	sub ax, bx ;Hacemos la resta de ax y bx
	jmp cont

multi:

	imul bx	;Multiplicamos ax y bx
	cmp dx, 0
	je cont
	cmp dx, 0FFFFh
	jne error

cont:
	mov si, offset sresul+11 ;En SI apuntamos a la cadena sresul pero en la posicion 11, pues esta se encuentra despues del mensaje ya escrito anteriormente
	call sprint ;Llamamos a sprint (Linea 157)
	mov si, offset sresul ;Apuntamos SI al inicio de sresul
	call aputs ;Llamamos aputs para imprimir en pantalla (Linea 196)
	jmp salir

error:
;Impresion del mensaje de error terminado en '$'
	mov ah, 9
	mov dx, offset msger
	int 21h

salir:
	mov al, 13		; Retorno de carro
	mov ah, 0Eh
	int 10h

	mov ah, 04Ch
	mov al, [codsal]
	int 21h

;****************************************
; SSCAN
;
; Obtiene de la cadena soper los dos
; datos y el caracter que representa
; la operacion.
;
; Parametros:
;	SI = cadena
;
; Regresa:
;	AX = Primer dato
;	BX = Segundo dato
;	CX = Simbolo de la operacion
;
;****************************************
proc sscan
	cld

	mov di, offset aux ;Apuntamos a aux, vamos a necesitarla para usar aatoi a cada uno de los numeros
	movsb	; Copiar directamente el primer caracter (Pues este puede ser un simbolo '-')
			;Movsb copia de SI a donde apunta DI (de supper a aux en este caso) y saltan al siguiente posicion
@@mien1:
	mov al, [byte si] ; Copia a al a donde apunta SI (supper)
	cmp al, '+'
	je @@signo
	cmp al, '-'
	je @@signo
	cmp al, '*'
	je @@signo
	cmp al, '/'
	je @@signo
	;Compara si encuentra uno de los simbolos de la calculadora
	cmp al, 0
	je @@error ;Si encuentra el fin de la cadena antes del signo, da un error del programa y regresa 0 en cx

	movsb ;Movsb copia de SI a donde apunta DI (de supper a aux en este caso) y saltan al siguiente posicion
	jmp @@mien1

@@signo:
	xor cx, cx ;Limpia cx
	lodsb			; Guardar el signo en al, pero lo movemos a cl para regresarlo ahi y aumento SI
	mov cl, al
	push si			;Guarda a donde esta apuntando SI, para recuperarlo despues
	mov si, offset aux ;Apuntamos SI a aux para poder llamar a aatoi
	call aatoi		;Llamamos a aatoi (ASCII_N)
	pop si			;Recuperamos SI (Donde nos quedamos de la cadena supper [Despues del signo])
	mov bx, ax		; Guardar el resultado (aatoi regresa el resultado en ax, pues lo resguardamos en bx)

	mov di, offset aux
	movsb	; Copiar directamente el primer caracter del segundo numero, de SI a DI y se incrementan

@@mien2:
	mov al, [byte si] ;Se mueve a al, el caracter al que apunta SI (de la cadena supper)

	cmp al, 0 	;Se compara si el caracter al que apunta es 0 (NO '0'), cuando es 0, salta
	je @@fin
	movsb ;Copia de supper a aux
	jmp @@mien2

@@fin:
	mov si, offset aux ;Se pone SI apuntando a aux para poder llamar a aatoi
	call aatoi ; Regreas el numero en binario en ax
	xchg ax, bx ;Se intercambian los numeros (El primero en ax y el segundo en bx [Para la resta y division])
	ret

@@error:
	mov cx, 0
	ret
endp sscan

;****************************************
; SPRINT
;
; Recibe el resultado de la operaci�n
; en binario y forma la cadena con la
; representaci�n del resultado en decimal,
; binario y hexadecimal.
;
; Parametros:
;	SI = cadena para guardar resultado
;	AX = resultado de la operacion
;
; Regresa:
;	SI = cadena con el resultado
;
;****************************************
proc sprint
	push si

	mov bx, 10 ;Coloca la base en 10 para el decimal
	call aitoa ;Llama a aitoa (ASCII_N 276)

	mov si, offset aux ;Movemos SI a donde esta aux
	mov bx, 2 ;Definimos la base 2
	call aitoa ;Llama a aitoa (ASCII_N 276) (Regresa en aux SI, el numero en binario escrito)
	mov di, offset sresul ;Colocamos DI a donde apunta sresul (En este momento solo tenemos el decimal)
	call astrcat ;Llamamos a la concatenacion de cadenas (STRING 165)
				
	mov si, offset aux ;Movemos SI a donde esta aux
	mov bx, 16 ;Definimos la base 16
	call aitoa ;Llama a aitoa (ASCII_N 276) (Regresa en aux SI, el numero en hexadecimal escrito)
	mov di, offset sresul ;Colocamos DI a donde apunta sresul (En este momento solo tenemos el decimal y el binario)
	call astrcat ;Llamamos a la concatenacion de cadenas (STRING 165)

	pop si
	ret
endp sprint

;****************************************
; APUTS
;
; Despliegue en la pantalla una cadena
; terminada en cero.
;
; Parametro: SI = cadena
;
;****************************************
proc aputs
	push ax
	push bx

;Definimos ah 0Eh para imprimir en pantalla con la interrupcion 10h
	mov ah, 0Eh
	mov bh, 0 ;0 para comparar hasta el fin de cadena

	cld ;Bandera de direccion en 0

@@while:
	lodsb ;Copia a lo que apunta SI en al y aumenta SI
	cmp	al, 0 ;Si es cero, salta el ciclo
	je @@endwhi
;Si no, lo imprime en pantalla y se cicla
	int 10h
	jmp @@while

@@endwhi:
	pop bx
	pop ax
	ret

endp aputs

;****************************************
; AGETS
;
; Lee del teclado una cadena. La lectura
; termina cuando se presiona ENTER.
;
; Parametro: DI = cadena
;
;****************************************
proc agets
	push ax ;Resguarda ax, bx y DI (Son aquellas que se utilizan en el procedimiento)
	push bx
	push di ;A pesar de guardar DI, sigue siendo el mismo al que apuntaba

	mov bh, 0

	cld

@@while:
	mov ah, 10h ;Extrae un caracter del teclado "expandido" y la almacena en al
	int 16h

	mov ah, 0Eh ;Imprimi el caracter que se encuentra en al
	int 10h
	
	cmp al, 13 ;Si el caracter es un retorno de carro o enter, se acaba
	je @@endwhi

	cmp al, 8 ;Si el caracter es un backspace, se decrementa di (retroc) y se lee de nuevo
	je @@retroc

	stosb ;Si no cumple con lo anterior, almacena ese caracter en donde apunta DI
	jmp @@while

@@retroc:
	dec di
	jmp @@while

@@endwhi:

	mov al, 10 
	mov ah, 0Eh
	int 10h ;Salta de linea con esta interrupcion (al=10)

	pop di
	pop bx
	pop ax
;Devolvemos los valores anteriores
	ret

endp agets

end inicio