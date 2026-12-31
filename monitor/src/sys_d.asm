; ##############################################################################
; File: sys_d.asm
; Desc: System data and stack implementation
; ##############################################################################

						include "sys_data.inc"

sys_d_dp:				rmb		SYS_DATA_DP_SIZE
sys_d_ss:				rmb		SYS_DATA_STACK_SIZE
sys_d_ss_top:
sys_d_us:				rmb		SYS_DATA_STACK_SIZE
sys_d_us_top:

