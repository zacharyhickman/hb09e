; ##############################################################################
; File: acia.inc
; Desc: Asynch. communications interface adapter addresses and consts
; ##############################################################################

						if 		!__ACIA_INC__
__ACIA_INC__ 			equ 	1

; ##############################################################################
; Addresses
; ##############################################################################

ACIA_CTRL				equ		$DF00
ACIA_STAT				equ		$DF00
ACIA_DATA				equ		$DF01

; ##############################################################################
; Constants
; ##############################################################################

ACIA_RX_BUF_SIZE		equ		256
ACIA_TX_BUF_SIZE		equ		256
ACIA_RX_BUF_LVL_HI		equ		192						; Threshold above Rx size to send XOFF, and set local Rx pause
ACIA_RX_BUF_LVL_LO		equ		64						; Threshold below Rx size to send XON, and clear local Rx pause
ACIA_RX_XOFF			equ		%00000001				; Bit 0: Rx XOFF request, cleared by Tx after processed
ACIA_RX_XON				equ		%00000010				; Bit 1: Rx XON request, cleared by Tx after processed
ACIA_TX_FULL			equ		%00000100				; Bit 2 is local Tx buf full
ACIA_RX_FULL			equ		%00001000				; Bit 3 is local Rx buf full
ACIA_DCD_ERR			equ		%00010000				; Bit 4 is DCD error

						endif							; __ACIA_INC__
