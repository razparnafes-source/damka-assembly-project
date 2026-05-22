;win if malka
;win if one player is gone completely
;two players
;alternating turn
;NO double eat
;cant move backwards

;TO DO:
;checks on array not on screen
;ADD A ITS GOOD THING
;CHECK IF WHAT I HAVE SO FAR WORKS
;WINCHECK
dseg segment
 damka 	db 0,2,0,2,0,2,0,2
 dLen1 = $-damka
		db 2,0,2,0,2,0,2,0
		db 0,2,0,2,0,2,0,2
		db 1,0,1,0,1,0,1,0
		db 0,1,0,1,0,1,0,1
		db 3,0,3,0,3,0,3,0
		db 0,3,0,3,0,3,0,3
		db 3,0,3,0,3,0,3,0
 dLen0 = ($-damka)/dLen1
 turn db 0
 k db 0
 x1 dw 0
 y1 dw 0
 x2 dw 0
 y2 dw 0
 x3 dw 0
 y3 dw 0
dseg ends
cseg segment
 assume cs:cseg, ds:dseg
 
 start: mov ax, dseg
		mov ds, ax
hey:	mov ah, 2
		mov cl, 25d
		mov dl, 10
clear:	int 21h
		dec cl
		jnz clear
		mov dl,0
		mov dh,0
		mov bh,0
		int 10h
		mov x1, 0
		mov y1, 0
		;print array
		mov cx, dLen0
		mov bx, 0
nextrow:mov si, 0
nextcol:mov dl, damka[bx][si]
		add dl , '0'
		int 21h
		inc si
		cmp si, dLen1
		jnz nextcol
		mov dl, 10
		int 21h
		mov dl, 13
		int 21h
		add bx, dLen1
		loop nextrow
		mov dl,0
		mov dh,0
		mov bh,0
		int 10h
		jmp malka
		
win3:	mov dl,40
		mov dh,10
		int 10h
		mov dl, '3'
		int 21h
jmp vvvv
win2:	mov dl,40
		mov dh,10
		int 10h
		mov dl, '2'
		int 21h
jmp vvvv
		;wincheck for malka and in general
malka:	mov si, dLen0*dLen1
		sub si, dLen1 + 1
		mov bx, 0
lop:	cmp damka[bx][si], 2
		jz win2
		inc bx
		cmp bx, dLen1
		jnz lop
		
		mov bx, 0
lop1:	cmp damka[bx], 3
		jz win3
		inc bx
		cmp bx, dLen1
		jnz lop1
		
winc:	mov bx, 0
v:		cmp damka[bx], 2
		jz jtvv
		inc bx
		cmp bx, (dLen0*dLen1)-1
		jnz v
		jmp win3
		mov bx, 0
vc:		cmp damka[bx], 3
		jz jtvv
		inc bx
		cmp bx, (dLen0*dLen1)-1
		jnz vc
		jmp win2

jtvv:	jmp vvvv		
ate2:	mov damka[bx][si], 1
		mov bx, x3
		mov si, y3
		mov damka[bx][si], 2
		mov bx, x2
		mov si, y2
		mov damka[bx][si], 1
		dec turn
		jmp hey
ate3:	mov damka[bx][si], 1
		mov bx, x3
		mov si, y3
		mov damka[bx][si], 3
		mov bx, x2
		mov si, y2
		mov damka[bx][si], 1
		inc turn
		jmp hey
good2:	mov bx, x3
		mov si, y3
		mov damka[bx][si], 2
		mov bx, x2
		mov si, y2
		mov damka[bx][si], 1
		dec turn
		jmp hey
good3:	mov bx, x3
		mov si, y3
		mov damka[bx][si], 3
		mov bx, x2
		mov si, y2
		mov damka[bx][si], 1
		inc turn
		jmp hey
		
between2:cmp x2, bx
		jnc bet2
		sub si, dLen1
		dec bx
		cmp damka[bx][si], 3
		jz jtat2
		jmp vvvv
bet2:	sub si, dLen1
		inc bx
		cmp damka[bx][si], 3
		jz jtat2
		jmp vvvv
jtat2:	jmp ate2
eat2:	mov bx, x2
		mov si, y2
		mov x1, bx
		mov y1, si
		mov si, y3
		mov bx, x3
		add y1, dLen1 + dLen1
		cmp y1, si
		jnz jtv
		sub x1, 2
		cmp x1, bx
		jz between2
		add x1, 4
		cmp x1, bx
		jz between2
jtv:	jmp vvvv

allowed2:mov bx, x2
		mov si, y2
		mov x1, bx
		mov y1, si
		mov bx, x3
		mov si, y3
		add y1, dLen1
		cmp y1, si
		jnz eat2
		inc x1
		cmp x1, bx
		jz jtg2
		sub x1, 2
		cmp x1, bx
		jz jtg2
		jmp eat2

jtg2:	jmp good2
between3:cmp x2, bx
		jnc bet3
		add si, dLen1
		dec bx
		cmp damka[bx][si], 2
		jz jta3
		jmp vvvv
bet3:	add si, dLen1
		inc bx
		cmp damka[bx][si], 2
		jz jta3
		jmp vvvv
jta3:	jmp ate3
jtg3:	jmp good3		
eat3:	mov bx, x2
		mov si, y2
		mov x1, bx
		mov y1, si
		mov si, y3
		mov bx, x3
		sub y1, dLen1 + dLen1
		cmp y1, si
		jnz jtv1
		add x1, 2
		cmp x1, bx
		jz between3
		sub x1, 4
		cmp x1, bx
		jz between3
jtv1:	jmp vvvv
		
allowed3:mov bx, x2
		mov si, y2
		mov x1, bx
		mov y1, si
		mov bx, x3
		mov si, y3
		sub y1, dLen1
		cmp y1, si
		jnz eat3
		dec x1
		cmp x1, bx
		jz jtg3
		add x1, 2
		cmp x1, bx
		jz jtg3
		jmp eat3

turnn:	cmp turn, 1
		jz jta2
		jmp allowed3
jta2:	jmp allowed2
b1:		dec k
		mov bx, x1
		mov si, y1
		mov x3, bx
		mov y3, si
		;cmp al, '1'
		cmp damka[bx][si], 1
		jz turnn
		jmp vvvv
		
kinc:	mov cx, x1
		mov x2, cx
		mov cx, y1
		mov y2, cx
		inc k
		jmp vvvv

p02:	mov bx, x1
		mov si, y1
		cmp damka[bx][si], 2
		jz kinc
		jmp vvvv
p03:	mov bx, x1
		mov si, y1
		cmp damka[bx][si], 3
		jz kinc
		jmp vvvv
		
c1:		cmp turn, 1
		jz p02
		jmp p03
		
a1:		cmp k, 1
		jz b1
		jmp c1
	
mtr:	inc dl
		inc x1
		mov ah, 2
		int 10h
		cmp si, 1
	jmp vvvv
	
mtl: 	dec dl
		dec x1
		mov ah, 2
		int 10h
	jmp vvvv
	
mtu:	dec dh
		sub y1, dLen1
		mov ah, 2
		int 10h
	jmp vvvv
	
mtd: 	inc dh
		add y1, dLen1
		mov ah, 2
		int 10h
	jmp vvvv

 vvvv:  mov ah, 7
		int 21h
		cmp al, 'w'
	jz mtu
		cmp al, 'a'
	jz mtl
		cmp al, 's'
	jz mtd
		cmp al, 'd'
	jz mtr
		cmp al, ' '
	jz a1
		cmp al, 01bh
	jnz vvvv
		int 3
cseg ends
end start