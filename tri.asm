ideal
dosseg
model small
stack 256

dataseg
codsal	db	0
l1	dw	?
l2	dw	?
l3	dw	?
r	db	?

codeseg
inicio:
	mov ax, @data
	mov ds, ax

	mov ax, [l1]
	add ax, [l2]
	cmp ax, [l3]
	ja tri
	mov ax, [l2]
	add ax, [l3]
	cmp ax, [l1]
	ja tri
	mov ax, [l3]
	add ax, [l1]
	cmp ax, [l2]
	ja tri
no:
	mov [r], 'N'
	jmp salir
tri:
	mov ax, [l1]
	cmp ax, [l2]
	je ig
	jmp dif
ig:
	cmp ax, [l3]
	je equi
	jmp isos
dif:
	mov ax, [l3]
	cmp ax, [l1]
	je isos
	cmp ax, [l2]
	je isos
	jmp esca
isos:
	mov [r], 'I'
	jmp salir
equi:
	mov [r], 'E'
	jmp salir
esca:
	mov [r], 'S'
salir:
	mov ah, 04Ch
	mov al, [codsal]
	int 21h
	end inicio