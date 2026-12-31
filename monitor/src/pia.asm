; ##############################################################################
; File: pia.asm
; Desc: Parallel interface adapter implementation
; ##############################################################################

						include "pia.inc"

pia_init:
						rts

pia_isr_a:
						lda		PIA_DATA_A				; FIXME: Only clearing IRQ for now
						rti

pia_isr_b:
						lda		PIA_DATA_B				; FIXME: Only clearing IRQ for now
						rti
