; ##############################################################################
; File: acia.asm
; Desc: Asynch. communications interface adapter implementation
; ##############################################################################

						include "acia.inc"
						include "ascii.inc"

; Initializes the ACIA and memory buffers
acia_init:
						lda		#%00000011			
						sta		ACIA_CTRL				; Reset
						lda		#%00010101
						sta		ACIA_CTRL				; No Rx int., ~RTS lo, no 
														; Tx int., 8n1, div16
						lda		acia_d_rx_wr_ptr		; Init Rx/Tx wr ptr and rd ptr to same value
						sta		acia_d_rx_rd_ptr		
						sta		acia_d_tx_wr_ptr
						sta		acia_d_tx_rd_ptr
						rts

; Get Rx buffer size into A
; Clobbers:
;   CC, A
; Returns:
;   A = Rx buffer size
acia_rx_buf_a:
						lda		acia_d_rx_wr_ptr		; Subtract Rx ptr from Wr ptr to get buf size
						suba	acia_d_rx_rd_ptr
						rts								; A = Rx buffer size

; Get Tx buffer size into A
; Clobbers:
;   CC, A
; Returns:
;   A = Tx buffer size
acia_tx_buf_a:
						lda		acia_d_tx_wr_ptr		; Subtract Tx ptr from Wr ptr to get buf size
						suba	acia_d_tx_rd_ptr
						rts								; A = Tx buffer size

; Tx char in A
acia_put_a:
						rts

; Loads char from Rx buf into A
; Clobbers: 
;   CC, A
; Arguments:
;   N/A
; Returns:
;   A = char at current Rx rd ptr
acia_get_a:
						jsr		acia_rx_buf_a			; Get Rx buf size into A
						beq		acia_get_a				; Loop until char available
						pshs	X, B					; Save X and B
						ldx		acia_rx_buf				; Load X with Rx buf base address
						ldb		acia_rx_buf_rd_ptr		; Load B with Rx buf read pointer
						lda		B, X					; Get char at [rx_buf+rd_ptr]
						incb							; Increase Rx rd pointer
						stb		acia_rx_buf_rd_ptr		; Save Rx rd pointer
						puls	X, B					; Restore X and B
						rts


; Loads char from ACIA into Rx buf
; Clobbers: 
;   CC, A
; Arguments:
;   A = ACIA_STAT
; Returns:
;   N/A
; TODO: Need to handle flow control in a way that is ISR friendly. 
; Need ACIA_RX_XON to request XON, ACIA_RX_XOFF to request XOFF. Both bits will be in acia_d_sw_ctrl.
; - Subroutine acia_isr_rx will set ACIA_RX_XOFF bit if above Rx threshold and enable Tx interrupts.
; - Subroutine acia_get_a will set ACIA_RX_XON bit if under Rx threshold and enable Tx interrupts.
; - Subroutine acia_isr_tx will send XOFF if ACIA_RX_XOFF asserted, then clear ACIA_RX_XOFF.
; - Subroutine acia_isr_tx will send XON if ACIA_RX_XON is asserted, then clear ACIA_RX_XON.
acia_isr_rx:
						bita	#$01					; Check for RDRF
						bne		1F						; Skip DCD/OVRN handling if RDRF set
						bita	#%00000100				; Check for DCD
						bqe		1F						; Skip DCD handling if DCD not set
						lda		ACIA_DATA				; Read data to clear DCD
						lda		acia_d_sw_ctrl			; Assert DCD error
						ora		#ACIA_DCD_ERR
						sta		acia_d_sw_ctrl			
						rts								; Exit
1:						lda		ACIA_DATA				; Get char
						cmpa	#XOFF					; Check for pause req
						bne		2F						; Skip Tx pause if no req
						lda		acia_d_sw_ctrl			; Assert local Tx pause bit
						ora		#ACIA_TX_PAUSE			
						sta		acia_d_sw_ctrl
						rts								; Exit
2:						cpma	#XON					; Check for resume req
						bne		3F						; Save char if no req
						lda		acia_d_sw_ctrl			; Clear Tx pause bit
						anda	#~ACIA_TX_PAUSE
						sta		acia_d_sw_ctrl
						rts								; Exit
3:						pshs	X, B					; Save X and B
						ldb		#acia_d_dp				; Init dp for ring buf
						tfr		B, DP
						setdp	#sysram_buf_dp
						ldb		acia_d_rx_wr_ptr		; Load Rx wr ptr
						ldx		acia_d_rx_buf			; Load rx buf base address
						sta		B, X					; Store char in A at [rx_buf+wr_ptr]
						incb							; Incr wr_idx
						stb		acia_d_rx_wr_idx		; Update wr_ptr
						puls	X, B					; Restore X and B
						jsr		acia_rx_buf_a			; Get Rx buf size in A
						cmpa	#ACIA_RX_BUF_LVL_HI		; Compare with XOFF threshold
						blo		4F						; Skip XOFF sending if under threshold
						lda		acia_d_sw_ctrl			; Check local Rx pause bit
						bita	#ACIA_RX_PAUSE			
						bne		4F						; Skip sending XOFF is already sent
						lda		#XOFF					; Send XOFF IMMEDIATELY!!!
						sta		ACIA_DATA				
						lda		acia_d_sw_ctrl			; Assert Rx pause bit
						ora		#ACIA_RX_PAUSE
						sta		acia_d_sw_ctrl
4:						rts

; Send pending chars from Tx buf
acia_isr_tx:
						ldb		acia_d_tx_tail			; Store tail in B
						cmpb	acia_d_tx_head			; Check if Tx tail == head
						beq		99F						; Exit if no Tx data pending
						pshs	X						; Save X
						ldx		acia_d_tx_buf			; X = tx_buf
						lda		B,X						; A = [tx_buf + tail]
						puls	X						; Restore X
						incb							; Increment tail
						andb	#ACIA_TX_BUF_MASK		; Wrap value to buf size
						stb		acia_d_tx_tail			; Save new wrapped tail
						sta		ACIA_DATA				; Tx char from A
99:
						rts

