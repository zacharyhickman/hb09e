; ##############################################################################
; File: int_irq.asm
; Desc: IRQ interrupt service routine implementation 
; ##############################################################################

						include	"ptm.inc"
						include	"pia.inc"
						include "acia.inc"

; Jump table thing; all of these need to call rti
piaint_a:				jmp		pia_isr_a				
aciaint_tx:				jmp		acia_isr_tx
aciaint_rx:				jmp		acia_isr_rx
ptmint_t123:			jmp		ptm_isr_t123
piaint_b:				jmp		pia_isr_b

; Figure out what just interrupted as fast as possible
; Priority is:
;    1. PIA port B (STEBus ATNRQ)
;    2. PTM	(Software timer)
;    3. ACIA (COM port)
;    4. PIA port A (Generic I/O)
int_irq_isr:
						lda		PIA_CTRL_B				; Check PIA B ctrl bits 7 (IRQ1) and 6 (IRQ2)
						bita	#%11000000				
						bne		piaint_b				; Handle intr on CB1 and/or CB2 (isr must figure out which, if not both)
						lda		PTM_STAT				; Check PTM status bit 7 (composite T1+2+3 IRQ)
						bmi		ptmint_t123				; Handle intr on t1, t2, or t3 if set; let the isr figure out which
						lda		ACIA_STAT				; Check ACIA status bit 7 (composite Rx/Tx IRQ)
						bpl		2F						; Skip ACIA handling if not set
						bita	#%00100101      		; Check bits 0 (RDRF), 2 (DCD), and 5 (OVRN)
						bne		aciaint_rx				; Handle Rx intr if RDRF|DCD|OVRN set
						beq		aciaint_tx				; Handle Tx inter if RFRG|DCD|OVRN not set (Tx int assumed)
2:						lda		PIA_CTRL_A				; Check PIA A ctrl bit 7
						bita	#%11000000
						bne		piaint_a				; Handle intr on CA1 and/or CA2 (isr must figure out which, if not both)
						rti	

