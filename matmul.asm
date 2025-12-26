ROW_SIZE equ 2
ELEM_SIZE equ 2
MAT_SIZE equ 2

; jesusiamtiredandIevenhavestarted

start:
	lea matC, a2
	move.w #0, d7 ; this is the i=0 row counter 

row_loop:
	move.w #0, d6 ; and this one the column counter

col_loop:
	; we aim to calculate the C_ij = A_ik B_kj
	move.l #0, d2 ; accum
	move.w #0, d5 ; k=0 (notice the pattern in move.w and the name of d7,d6,d5...

; now the pain starts

k_loop:
	; for A_ik
	; notice here we want to get the offset (i * ROW_SIZE + k) * ELEM_SIZE the tensor
	move.w d7, d0 
	muls #ROW_SIZE, d0
	add.w d5, d0          
	muls #ELEM_SIZE, d0 ; notice everything we have done here is to set d0 for the tensor size of a matrix
	lea matA, a0 
	move.w 0(a0,d0.w), d1 ; we're paossing d1 = A_ik

	; the same for B_kj
	move.w  d5, d0
        muls    #ROW_SIZE, d0
        add.w   d6, d0
        muls    #ELEM_SIZE, d0
        lea     matB, a1
        move.w  0(a1,d0.w), d3  ; d3 = B_kj

	; d1 = A_ik B_kj
	muls d3, d1
	add.l d1, d2

	addq.w #1, d5
	cmp.w #MAT_SIZE, d5
	blt k_loop

	move.w d2, (a2)+

	addq.w #1, d6
	cmp.w #MAT_SIZE, d6
	blt col_loop

	addq.w #1, d7
	cmp.w #MAT_SIZE, d7
	blt row_loop

	rts

matA:
	dc.w    1, 2
        dc.w    3, 4

matB:
	dc.w    5, 6
        dc.w    7, 8

matC:   
	ds.w    4
        END     start
