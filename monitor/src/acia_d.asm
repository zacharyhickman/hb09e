; ##############################################################################
; File: acia_d.asm
; Desc: ACIA data storage locations in ram
; ##############################################################################

						include "acia.inc"

acia_d_dp:				align	256
acia_d_rx_buf:			rmb		ACIA_RX_BUF_SIZE
acia_d_dp:				align	256
acia_d_tx_buf:			rmb		ACIA_TX_BUF_SIZE
acia_d_dp:				align	256
acia_d_rx_wr_ptr:		rmb		1
acia_d_rx_rd_ptr:		rmb		1
acia_d_tx_wr_ptr:		rmb		1
acia_d_tx_rd_ptr:		rmb		1
acia_d_sw_ctrl:			rmb		1

