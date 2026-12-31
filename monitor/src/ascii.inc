; ##############################################################################
; File: ascii.inc
; Desc: Ascii text contants
; ##############################################################################

						if 		!__ASCII_INC__
__ASCII_INC__ 			equ 	1

NUL						equ		$00				; Null
ETX						equ		$03				; End of text
EOT						equ		$04				; End of transmission
BEL						equ		$07				; Bell
BS						equ		$08				; Backspace
TAB						equ		$09				; Horizontal tab
LF						equ		$0A				; Line feed
FF						equ		$0C				; Form feed
CR						equ		$0D				; Carriage return
XON						equ		$11				; Resume transmission
XOFF					equ		$13				; Pause transmission
NAK						equ		$15				; Negative ack
ESC						equ		$1B				; ANSI escape
SPC						equ		$20				; Space
DEL						equ		$7F				; Delete

						endif					; __ASCII_INC__
