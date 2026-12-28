; ##############################################################################
; File: memory.inc
; Desc: Memory map for hb09e.
; ##############################################################################

						if 		!__MEMORY_INC__
__MEMORY_INC__ 			equ 	1

; Dynamic page A
PAGE_A_START			equ		$0000
PAGE_A_SIZE				equ		$4000
PAGE_A_END				equ		PAGE_A_START + PAGE_A_SIZE

; Dynamic page B
PAGE_B_START			equ		$4000
PAGE_B_SIZE				equ		$4000
PAGE_B_END				equ		PAGE_B_START + PAGE_B_SIZE

; Dynamic page C
PAGE_C_START			equ		$8000
PAGE_C_SIZE				equ		$4000
PAGE_C_END				equ		PAGE_C_START + PAGE_C_SIZE

; Fixed ram
SYSRAM_START			equ		$C000
SYSRAM_SIZE				equ		$1E00
SYSRAM_END				equ		SYSRAM_START + SYSRAM_SIZE

; On-board device space
DEV_IO_START			equ		$DE00
DEV_IO_SIZE				equ		$0200
DEV_IO_END				equ		DEV_IO_START + DEV_IO_SIZE

; STE I/O space
STE_IO_START			equ		$E000
STE_IO_SIZE				equ		$1000
STE_IO_END				equ		STE_IO_START + STE_IO_SIZE

; Fixed read-only rom, write-only ram
ROM_RAM_START			equ		$F000
ROM_RAM_SIZE			equ		$1000
ROM_RAM_END				equ		ROM_RAM_START + ROM_RAM_SIZE

						endif 					; __MEMORY_INC__ 
