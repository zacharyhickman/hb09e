; ##############################################################################
; File: ptm.inc
; Desc: Programmable timer module addresses and consts
; ##############################################################################

						if 		!__PTM_INC__
__PTM_INC__		 		equ 	1

; ##############################################################################
; Addresses
; ##############################################################################

PTM_CTRL_1_OR_3			equ		$DE80 		
PTM_CTRL_2				equ		$DE81 		
PTM_T1_MSB				equ		$DE82
PTM_T1_LSB				equ		$DE83
PTM_T2_MSB				equ		$DE84
PTM_T2_LSB				equ		$DE85
PTM_T3_MSB				equ		$DE86
PTM_T3_LSB				equ		$DE87

PTM_STAT				equ		$DE81
PTM_T1_CNT				equ		$DE82		
PTM_T2_CNT				equ		$DE84
PTM_T3_CNT				equ		$DE86

; ##############################################################################
; Constants
; ##############################################################################

						endif					; __PTM_INC__
