; ##############################################################################
; File: ptm.asm
; Desc: Programmable timer module implementation
; ##############################################################################

						include "ptm.inc"

; Initializes the PTM; timer assignments:
;   T1 = periodic interrupt (masked for now)
;   T2 = buzzer (masked for now)
;   T3 = 16x 9600 baud clk (3,686,400 / 8 / 3 = 153,600)
ptm_init:
						lda		#%00000011			
						sta		PTM_CTRL_2				; Out mask, int mask, cont.  
														; op mode /w no int, 16b     
														; count, E clk, sel cr1
						sta		PTM_CTRL_1_OR_3			; Out mask, int mask, cont.  
														; op mode /w no int, 16b     
														; count, E clk, reset
						lda		#%00000010
						sta		PTM_CTRL_2				; Out mask, int mask, cont.  
														; op mode /w no int, 16b     
														; count, E clk, sel cr3
						lda		#%10000101	
						sta		PTM_CTRL_1_OR_3			; Out en, int mask, cont.
														; op mode /w no int, dual 
														; 8b count, ext. clk, div8
						lda		#$00
						sta		PTM_T3_MSB				; Dual 8b count M=0
						lda		#$02
						sta		PTM_T3_LSB				; Dual 8b count L=2
						lda		#%00000011
						sta		PTM_CTRL_2				; Out mask, int mask, cont.  
														; op mode /w no int, 16b
														; count, E clk, sel cr1
						lda		#%00000010
						sta		PTM_CTRL_1_OR_3			; Out mask, int mask, cont.  
														; op mode /w no int, 16b     
														; count, E clk, run
						rts
						lda		PIA_CTRL_B				; Check PIA B ctrl bits 7 (IRQ1) and 6 (IRQ2)

ptm_isr_t123:
						lda		PTM_T1_CNT				; FIXME: Only clearing IRQ for now
						lda		PTM_T2_CNT				; FIXME: Only clearing IRQ for now
						lda		PTM_T3_CNT				; FIXME: Only clearing IRQ for now
						rti
