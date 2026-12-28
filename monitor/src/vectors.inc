; ##############################################################################
; File: vectors.inc
; Desc: Vector service addresses and consts
; ##############################################################################

						if 		!__VECTORS_INC__
__VECTORS_INC__			equ 	1

; ##############################################################################
; Addresses
; ##############################################################################

VEC_RESERVED			equ		$FFF0
VEC_SWI3				equ		$FFF2
VEC_SWI2				equ		$FFF4
VEC_FIRQ				equ		$FFF6
VEC_IRQ					equ		$FFF8
VEC_SWI					equ		$FFFA
VEC_NMI					equ		$FFFC
VEC_RESET				equ		$FFFE


						endif					; __VECTORS_INC__
