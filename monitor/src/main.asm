; ##############################################################################
; File: main.asm
; Desc: ROM monitor for hb09e.
; ##############################################################################

						include "memory.inc"
						
						org		SYSRAM_START	
						include	"sys_d.asm"
						include	"acia_d.asm"

						org		ROM_RAM_START
						include	"ptm.asm"
						include	"acia.asm"
						include	"pia.asm"
						include	"mmucfg.asm"
						include "monitor.asm" 
						include	"int_irq.asm"
reset:
						orcc	#%01010000			; Mask IRQ/FIRQ
						lds		#sys_d_ss_top		; System stack in fixed ram
						ldu		#sys_d_us_top		; User stack in fixed ram
						lda		#sys_d_dp>>8		; Direct page in fixed ram
						tfr		a, dp
						setdp	sys_d_dp>>8			; Set asm direct page
						jsr		mmucfg_init			; Init mem map and board cfg
						jsr		ptm_init			; Init timer
						jsr		acia_init			; Init uart
						jsr		pia_init			; Init parallel ports
						andcc	#%10101111			; Unmask IRQ/FIRQ
main:
						jmp		monitor_main		; Start the rom monitor!

						include	"vectors.asm"
						
