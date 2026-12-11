ideal
dosseg
model small

codeseg
extrn astrupr:proc, astrlen:proc, astrrev:proc ;Procedimientos que se encuentran en STRING
public aatoi, aitoa

;**********************************************************
; AATOI                                                   
;                                                         
; Este procedimiento convierte una cadena terminada en 0,
; que representa un numero de tipo palabra con signo a
; binario. El signo si existe debe ser el primer caracter
; de la cadena. La cadena puede terminar en d, b, h
; indicando la base del numero. No se permiten espacios en 
; la cadena.
;
; Parametros:
;
;        SI = cadena con el numero
;
; Regresa:
;
;        AX = numero en binario
;
; El pseudocodigo del procedimiento es:
;
;     int aatoi(char *s)
;     {
;        astrup(cadena)
;        l = astrlen(s)
;        signo = obtenSigno(&s, &l)
;        base = obtenBase(s, &l)
;        n = atou(s, base, l)
;        if(signo) n *= -1
;        return n
;     }
;**********************************************************
proc    aatoi
	push    bx                ; Preserva BX, CX, DX, SI
	push    cx
	push    dx
	push    si

	call    astrupr           ; strup(cadena)
	call    astrlen           ; CX = strlen(cadena)
	call    obtenSigno        ; DX = [SI] == '-',
                              ; SI++, CX--
	call    obtenBase         ; BX = base, CX--
	call    atou              ; AX = atou(cadena)
	cmp     dx, 0             ; if(dx == 0)
	je      @@sig             ;    goto @@sig
	neg     ax                ; ax = -ax

@@sig:
	pop     si                ; Restaura SI, DX, CX, BX
	pop     dx
	pop     cx
	pop     bx
	ret
endp    aatoi

;**********************************************************
; OBTENSIGNO
;
; Este procedimiento que solo debe llamarlo aatoi, lee el
; primer caracter de una cadena que representa un numero de
; tipo palabra con signo y determina si este caracter
; representa el signo del numero.
;
; Parametros:
;
;       SI = cadena con el numero
;       CX = Longitud de la cadena
;
; Regresa:
;
;       CX : if([si] == '+' || [si] == '-') CX--
;       DX = [si] == '-'
;       SI : if([si] == '+' || [si] == '-') SI++
;
; El pseudocodigo de este procedimiento es:
;
;   int obtenSigno(char **s, int *l)
;   {
;      signo = 0
;      if(**s == �+�) goto @@pos
;      if(**s == �-�) goto @@neg
;      goto @@fin
;
;   @@neg:
;      signo = 1 
;   @@pos:
;      (*s)++
;      *l--
;        
;      return signo 
;   }
;**********************************************************
proc    obtenSigno
	xor dx, dx            	; dx = 0
	cmp [byte si], '+'    	; if([si] == '+')
	je @@pos             	;    goto @@pos
	cmp [byte si], '-'    	; if([si] == '-')
	je @@neg             	;    goto @@neg
	jmp @@fin             	; goto @@fin 
 
@@neg:  mov dx, 1			; DX = 1
@@pos:  inc si				; SI++
        dec cx				; CX--
@@fin:  ret
endp    obtenSigno

;**********************************************************
; OBTENBASE
;
; Este procedimiento que solo debe llamarlo aatoi, lee el
; �ltimo car�cter de una cadena que representa un n�mero de
; tipo palabra sin signo y determina la base en que est�
; representada el n�mero. Por omisi�n la base es 10.
;
; Par�metros:
;
;       SI = cadena con el n�mero
;       CX = Longitud de la cadena
;
; Regresa:
;
;       BX : if([si+cx-1] == 'B') BX = 2
;            else if([si+cx-1] == 'H') BX = 16
;            else BX = 10
;       CX : if([si+cx-1] == 'B' || [si+cx-1] == 'H' || 
;               [si+cx-1] == 'D') CX�
;
; El pseudocodigo de este procedimiento es:
;
;   int obtenBase(char *s, int *l)
;   {
;      p = s + astrlen(p) �1 
;      base = 10
;      if(*p == �B�) base = goto @@bin
;      if(*p == �H�) base = goto @@hex
;      if(*p == �D�) base = goto @@dec
;      goto @@fin
;
;   @@bin:
;      base = 2
;      goto @@dec
;   @@hex:
;      base = 16
;   @@dec:
;      *l�
;   @@fin:
;      return base
;   }
;**********************************************************
proc    obtenBase
	push    si              ; Preserva SI
	add     si, cx          ; SI = cadena + strlen(
	dec     si              ;      cadena) � 1
	mov     bx, 10          ; base = 10

	cmp     [byte si], 'B'  ; if([si] == 'B')
	je      @@bin           ;    goto @@bin
	cmp     [byte si], 'H'  ; if([si] == 'H')
	je      @@hex           ;    goto @@hex
	cmp     [byte si], 'D'  ; if([si] == 'D')
	je      @@dec           ;    goto @@dec
	jmp     @@fin           ; goto @@fin 
 
@@bin:  mov     bx, 2		; base = 2
        jmp     @@dec		; goto @@dec
@@hex:  mov     bx,16		; Base = 16
@@dec:  dec     cx			; CX--
@@fin:	pop si				; Restaura SI
        ret
endp    obtenBase 
 
;**********************************************************
; ATOU
;
; Este procedimiento que solo debe llamarlo aatoi,
; convierte una cadena que representa un numero de tipo
; palabra sin signo a binario.
;
; Parametros:
;
;       SI = cadena con el numero
;       BX = 2, 10, 16, base del numero
;       CX = strlen(cadena)
;
; Regresa:
;
;       AX = numero en binario
;
; El pseudocodigo de este procedimiento es:
;
;   int atou (char *s, int base, int l)
;   {
;      n = 0
;      if(�l) goto @@fin
;
;      do
;      {
;         n = base*n + valC(*s)
;         s++
;      }
;      while(--l > 0)
;      return n
;   }
;**********************************************************
proc    atou
	push   dx                 ; Preserva DX, DI
	push   di
	
	xor     ax, ax            ; n = 0
	jcxz    @@fin             ; if(!CX) goto @@fin
	
	xor     di, di				; n = 0
@@do:                           ; do
                                ; {
        mov     ax, di          ;    AX = base*n
        mul     bx
        mov     dl, [byte si]   ;    DX = [SI]
        xor     dh, dh
        call    valC            ;    DX = val([SI])
        add     ax, dx          ;    AX = base*n + DX
        mov     di, ax          ;    n = AX
        inc     si              ;    SI++
        loop    @@do            ; } while(--CX > 0)

	mov     ax, di
@@fin: 
	pop     di                ; Restaura DI, DX
	pop     dx
	ret
endp    atou 
 
;**********************************************************
; VALC
;
; Este procedimiento que solo debe llamarlo atou, convierte
; un caracter que representa un numero a su valor en
; binario.
;
; Parametros:
;
;        DX = caracter
;
; Regresa:
;
;        DX = numero
;
; El pseudocodigo de este procedimiento es:
;
;   int valC(char ch)
;   {
;      if(ch > �9�) goto @@hex 
;      return ch - �0�
;
;   @@hex:
;      return ch � (�A�- 10)
;   }
;**********************************************************
 
proc    valC
        cmp     dx, '9'
        ja      @@hex
        sub     dx, '0'
        ret 
 
@@hex:  sub     dx, 55
	ret
endp    valC

;**********************************************************
; AITOA
;                                                         
; Este procedimiento convierte un numero binario a una
; cadena con su representacion en cualquiera de las tres
; bases: binario, decimal y hexadecimal.
;
; Parametros:
;
;       SI = cadena en la cual guardar el numero
;		AX = numero a convertir
;		BX = base (2, 10, 16)
;
; Regresa:
;
;		SI = cadena con el numero convertido
;
;**********************************************************
proc    aitoa
	push si ;Guardamos donde inicia esa cadena
	push ax ;Guardamos el numero
	cmp ax, 0 ;Si el numero es mayor o igual a 0, salta a inicia
	jge @@inicia
	cmp bx, 10 ;Si la base es 10 y es menor a 0, entonces coloca un menos en la primera posicion de la cadena
	jne @@inicia
	neg ax ;Hace positivo el numero, para escribirlo normalmente
	mov [byte si], '-'
	inc si
@@inicia:
	push dx ;Guardamos dx y SI 
	push si

@@ciclo:
	xor dx, dx ;Limpiamos dx
	div bx		; Dividir entre la base
	cmp dx, 10 ;Si el residuo es mayor o igual a 10, va a hex (Esto es solo cuando la division es con base 16)
	jae @@hex
	add dx, 30h	; Convertir a caracter numerico (Al residuo, se le suman 30h [48d] para llegar a su ascii)
	jmp @@cont
@@hex:
	add dx, 55	; Convertir a caracter hexadecimal
@@cont:
	mov [byte si], dl ;Se escribe en SI, el valor del residuo que se encuentra en dx(Como no es mayor nunca a 256, se escribe dl)
	inc si ;Incrementamos el apuntador 
	cmp ax, 0 ;Si el cociente es 0, se acaba el ciclo
	jne @@ciclo

	mov [byte si], 0 ;Al final de la conversion, se le coloca un 0 al final de la cadena
	pop si ;Regresamos SI a donde inicia el numero
	call astrrev ;Llamamos a astrrev para voltear la cadena terminada en 0 (STRING 118)

	cmp bx, 16 ;Si la base es 16 
	je @@baseh
	cmp bx, 2 ;Si la base es 2
	je @@baseb
	;Si la base es 10
	mov [byte si], 'd' ;Coloca una d al final del numero
	jmp @@salir

@@baseh:
	mov [byte si], 'h' ;Coloca una h al final del numero
	jmp @@salir

@@baseb:
	mov [byte si], 'b' ;Coloca una b al final del numero

@@salir:
	inc si
	mov [byte si], 0 ;Al momento de voltear la cadena, removimos este 0, lo volvemos a agregar al final de la cadena
	pop dx
	pop ax
	pop si
	ret
endp    aitoa

end