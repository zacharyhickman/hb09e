; ##############################################################################
; File: sysram.asm
; Desc: Fixed system ram implementation
; ##############################################################################

						include "sysram.inc"

						rmb		SYSRAM_STACK_SIZE
sysram_ss_top:
						rmb		SYSRAM_STACK_SIZE
sysram_us_top:
