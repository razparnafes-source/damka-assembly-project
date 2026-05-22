dseg segment
dseg ends
cseg segment
assume ds:dseg, cs:cseg
	Start:	mov ax,dseg
			mov ds,ax
			mov ah, 0
			mov al, 12h		;	640x480		;	16 color
			;mov al, 13h	;	320x200		;	256 color
			int 10h

			mov ah, 0ch
			mov al, 4
			mov bh, 0
			mov cx, 300
			mov dx, 110
	Draw:	int 10h
			loop Draw
	Sof:	int 3h
cseg ends
end 	Start		


















dseg segment
	board	db	0,0,0,0,0,0,0,0
	ROW_LENGTH	=	$-board
			db	0,0,0,0,0,0,0,0
			db	0,0,0,0,0,0,0,0
			db	0,0,0,1,2,0,0,0
			db	0,0,0,2,1,0,0,0
			db	0,0,0,0,0,0,0,0
	COL_LENGTH	=	($-board) / ROW_LENGTH
	boardTopLeftX		dw	44
	boardTopLeftY		dw	44
	mishbetsetWidth		dw	40
	mishbetsetHeight	dw	40
	boardColor			db	11
	player1Color		db	4
	player2Color		db	5
	shuraLength			dw	?
	amudaLength			dw	?

	mishbetsetX			db	5
	mishbetsetY			db	4

dseg ends
cseg segment
assume ds:dseg, cs:cseg
DrawBoard	proc
			mov ax, mishbetsetWidth
			mov ah, ROW_LENGTH
			mul ah
			mov shuraLength, ax

			mov ax, mishbetsetHeight
			mov ah, COL_LENGTH
			mul ah
			mov amudaLength, ax

			mov ah, 0ch
			mov al, boardColor
			mov bh, 0
			mov bl, COL_LENGTH + 1
			mov dx, boardTopLeftY
	DrawNextShura:			
			mov si, shuraLength
			mov cx, boardTopLeftX
	DrawNextPixelAtRow:
			int 10h
			inc cx
			dec si
			jnz DrawNextPixelAtRow
			add dx, mishbetsetHeight
			dec bl
			jnz DrawNextShura


			mov ah, 0ch
			mov al, boardColor
			mov bh, 0
			mov bl, ROW_LENGTH + 1
			mov cx, boardTopLeftX
	DrawNextAmuda:			
			mov si, amudaLength
			mov dx, boardTopLeftY
	DrawNextPixelAtCol:
			int 10h
			inc dx
			dec si
			jnz DrawNextPixelAtCol
			add cx, mishbetsetWidth
			dec bl
			jnz DrawNextAmuda

			ret
DrawBoard	endp
			
	Start:	mov ax,dseg
			mov ds,ax
			mov ah, 0
			mov al, 12h
			int 10h
			call DrawBoard


	Sof:	int 3h
cseg ends
end 	Start		













dseg segment
	left		dw	40
	up			dw	40
	tempLeft	dw	40
	tempUp		dw	40
	row			db	4
	col			db	2
	topLeftX	dw	?
	topLeftY	dw	?
dseg ends
cseg segment
assume ds:dseg, cs:cseg
			
	Start:	mov ax,dseg
			mov ds,ax

			mov ah, 0
			mov al, 12h
			int 10h

			mov ah, 0ch
			mov al, 5
			mov bh, 0

	NextCol:mov dx, up
			mov cx, left
	Draw:	int 10h
			inc dx
			cmp dx, 340
			jc Draw
			add left, 40
			cmp left, 360
			jc NextCol


	NextRow:mov dx, tempUp
			mov cx, tempLeft
	Draw2:	int 10h
			inc cx
			cmp cx, 340
			jc Draw2
			add tempUp, 40
			cmp tempUp, 360
			jc NextRow



			mov ah, 7
			int 21h 

	Kelet:	mov ah, 7
			int 21h
			cmp al, 27
			jz Sof
			cmp al, 'd'
			jnz Kelet
			inc col
			mov al, row
			mov dl, 40
			mul dl
			add ax, 40
			mov topLeftY, ax
			mov al, col
			mov dl, 40
			mul dl
			add ax, 40
			mov topLeftX, ax
			mov ah, 0ch
			mov al, 9
			mov bh, 0
			mov bl, 20
			mov cx, topLeftX
			add cx, 10
			mov dx, topLeftY
			add dx, 20
	DrawSaman:
			int 10h
			inc cx
			dec bl
			jnz DrawSaman
			jmp Kelet
	Sof:	int 3h
cseg ends
end 	Start		






DATA segment

	packedQueen	db  25, 255, 9, 2, 3, 2, 9, 255, 9, 2, 3, 2, 9, 255, 25, 255, 4, 2, 3, 2, 3, 2, 3, 2
				db  4, 255, 4, 2, 3, 2, 3, 2, 3, 2, 4, 255, 9, 2, 3, 2, 9, 255, 4, 2, 2, 4, 1, 4
				db  2, 2, 4, 255, 5, 2, 1, 4, 1, 4, 1, 2, 5, 255, 5, 15, 5, 255, 6, 13, 6, 255, 7, 1
				db  1, 7, 255, 8, 9, 8, 255, 8, 9, 8, 255, 25, 255, 9, 7, 9, 255, 9, 7, 9, 255, 9, 7
				db  9, 255, 7, 11, 7, 255, 25, 255, 6, 13, 6, 255, 6, 13, 6, 255, 5, 15, 5, 255, 2
				db  5, 255, 25, 255, 254
data	ends
CODE segment
assume ds:DATA, cs:CODE
	Strat:	mov ax, data
			mov ds, ax
CODE	ends
end		Start



	Queen			db	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,1,1,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,1,1,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,1,1,0,0,0,1,1,0,0,0,1,1,0,0,0,1,1,0,0,0,0,0ffh
					db	0,0,0,0,1,1,0,0,0,1,1,0,0,0,1,1,0,0,0,1,1,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,1,1,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,1,1,0,0,1,1,1,1,0,1,1,1,1,0,0,1,1,0,0,0,0,0ffh
					db	0,0,0,0,0,1,1,0,1,1,1,1,0,1,1,1,1,0,1,1,0,0,0,0,0,0ffh
					db	0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0feh
				
	HorseSmallW		db	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,1,1,1,1,0,1,1,1,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,1,1,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0ffh
					db	0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0ffh
					db	0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0ffh
					db	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0feh				
