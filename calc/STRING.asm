ideal
dosseg
model small

codeseg
public astrupr, astrlen, astrrev, astrcat

;**********************************************************
; ASTRUPR
;
; Este procedimiento convierte una cadena terminada en 0 a 
; may�sculas.
;
; Par�metros:
;
;        SI = cadena
;
; Regresa:
;
;        SI = scadena
;
; El pseudoc�digo de este procedimiento es:
;
;
;   char *astrupr(char *cadena)
;   {
;      n = astrlen(cadena)
;      if(�n) goto @@fin
;
;      p = q = cadena
;      do
;      {
;         ch = *(p++)
;         if(ch >= �a� && ch <= �z�) toupper(ch)
;         *(q++) = ch
;      }
;      while(--n > 0)
;
;      return cadena
;   } 
;**********************************************************
proc    astrupr
	push    ax                ; Preserva AX, CX, SI, DI
	push    cx
	push    si
	push    di 
 
	call    astrlen           ; CX = strlen(cadena) 
	jcxz    @@fin             ; if(!CX) goto @@fin 
	mov     di, si            ; DI = SI 
	cld                       ; Autoincrementa SI, DI
@@do:                         ; do
                              ; {
	lodsb                     ;    AL = [SI++]
	cmp     al, 'a'           ;    if(AL < 'a' ||
	jb      @@sig             ;       AL > 'z')
	cmp     al, 'z'
	ja      @@sig
	sub     al, 'a'-'A'       ;    AL = toupper(AL) 
 
@@sig:
	stosb                     ;    [DI++] = AL
	loop    @@do              ; }
                              ; while(--CX > 0)
@@fin:
	pop     di                ; Restaura DI, SI, CX, AX
	pop     si 
	pop     cx
	pop     ax
	ret
endp    astrupr

;**********************************************************
; ASTRLEN
;                                                         
; Este procedimiento regresa la longitud de una cadena
; terminada en 0.
;
; Par�metros:
;
;        SI = cadena
;
; Regresa:
;
;        CX = strlen(cadena) 
;
;
; El pseudoc�digo de este procedimiento es:
;
;   int astrlen(char *cadena)
;   { 
;      p = cadena
;
;      while(*p++);
;
;      return p � cadena - 1
;   }
;********************************************************** 
proc    astrlen
	push ax                 ; Preserva AX, DI
        push di 
 
        mov di, si            ; DI = SI
        xor al, al            ; AL = 0 
 
        cld                       ; Autoincrementa DI
@@whi:  scasb                     ; while([DI++]);
        jnz     @@whi 
 
        mov cx, di            ; CX = DI - SI � 1
        sub cx, si
        dec cx 
 
        pop di                ; Restaura DI, AX
        pop ax
        ret
endp    astrlen

;**********************************************************
; ASTRREV
;
; Este procedimiento invierte una cadena terminada en 0.
;
; Par�metros:
;
;        SI = cadena
;
; Regresa:
;
;        SI = cadena invertida
;
;**********************************************************
proc astrrev
	push bx
	push cx
	push ax
	push di ;Guarda esos valores pues se utilizan aqui

	cld ;Colocamos en 0 la bandera de direccion
	call astrlen ;Leemos la longitud de la cadena y nos la regresa en cx (Linea 72)
	mov bx, cx ;La movemos a bx (sigue en cx)
	mov di, si ;Igualamos di y si

@@do:
	lodsb ;(Movemos lo que apunta SI a al y aumenta SI); 
	cmp al, 0
	push ax ;Guardamos en la pila todos los caracteres las veces que dicte cx
	loop @@do

	mov cx, bx	;Restauramos cx
	mov si, di ;Volvemos SI a donde estaba antes (inicio de la cadena)

@@do2:
	pop bx ;Regreso en bx lo que guardamos antes (Los caracteres)
	mov [byte si], bl ;Escribimos en la cadena
	inc si ;Incrementamos SI
	loop @@do2 ;Lo hacemos cx veces

	pop di
	pop ax
	pop cx
	pop bx
	ret
endp astrrev

;**********************************************************
; ASTRCAT
;
; Este procedimiento concatena la cadena apuntada por SI
; a la cadena apuntada por DI.
;
; Par�metros:
;
;       SI = cadena1
;		DI = cadena2
;
; Regresa:
;
;		SI = cadena1
;       DI = cadenas concatenadas
;
;**********************************************************
proc astrcat
	push ax
	push si
	push di
;Guardamos ax, si y di
	xor al, al ;Limpiamos AL
	cld ;Bandera de direccion en 0

@@whi:
	scasb ;Compara lo que apunta DI con AL (0) [Para llegar en DI a donde se encuentra el 0 de fin de cadena]
	jnz @@whi

	dec di ;Borramos el 0
	mov [byte di], '=' ;Colocamos un =
	inc di ;Incrementamos DI

@@do:
	lodsb ;Carga en AL lo que esta apuntando SI
	stosb ;Copia lo que apunta SI a DI
	cmp al, 0 ;Hasta que llegue al 0 de SI
	jne @@do

@@fin:
	pop di
	pop si
	pop ax
	ret
endp astrcat

end