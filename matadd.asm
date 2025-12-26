start:
	lea matA, a0
	lea matB, a1
	lea matC, a2
	move.w #3, d0

loop:
	move.w (a0)+, d1
	add.w (a1)+, d1
	move.w d1, (a2)+
	dbra d0, loop

	rts

matA: 
	dc.w 1,2
	dc.w 3,4

matB:
	dc.w 5,6
	dc.w 7,8

matC:
	ds.W 4
	END start

