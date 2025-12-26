start:
	lea vec1, a0
	lea vec2, a1
	move.w #3, d0
	move.l #0, d2

loop:

	move.w (a0)+, d1
	muls (a1)+, d1
	add.l d1, d2
	dbra d0, loop

	rts

vec1: dc.w 1,2,3,4
vec2: dc.w 5,6,7,8

	END start
