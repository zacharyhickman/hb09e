; ##############################################################################
; File: vectors.asm
; Desc: Vector service implementation
; ##############################################################################

						include	"vectors.inc"

isr_reserved:
isr_swi3:
isr_swi2:
isr_firq:
isr_irq:
isr_swi:
isr_nmi:
						rti
						
						org		VEC_RESERVED
						fdb		isr_reserved

						org		VEC_SWI3
						fdb		isr_swi3

						org		VEC_SWI2
						fdb		isr_swi2

						org		VEC_FIRQ
						fdb		isr_firq

						org		VEC_IRQ
						fdb		isr_irq

						org		VEC_SWI
						fdb		isr_swi

						org		VEC_NMI
						fdb		isr_nmi

						org		VEC_RESET
						fdb		reset

