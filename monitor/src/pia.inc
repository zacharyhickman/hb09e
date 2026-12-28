; ##############################################################################
; File: pia.inc
; Desc: Parallel interface adapter addresses and consts
; ##############################################################################

						if 		!__PIA_INC__
__PIA_INC__		 		equ 	1

; ##############################################################################
; Addresses
; ##############################################################################

PIA_DATA_A				equ		$DE00			; Port A PIA_CTRL_REG_SEL = 1
PIA_DDR_A				equ		$DE00 			; Port A PIA_CTRL_REG_SEL = 0
PIA_CTRL_A				equ		$DE01
PIA_DATA_B				equ		$DE02			; Port B PIA_CTRL_REG_SEL = 1
PIA_DDR_B				equ		$DE02			; Port B PIA_CTRL_REG_SEL = 0
PIA_CTRL_B				equ		$DE03

; ##############################################################################
; Consts
; ##############################################################################

						endif					; __PIA_INC__
