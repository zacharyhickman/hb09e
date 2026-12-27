#set_units -time ns -capacitance pF -resistance Kohm -voltage V -current mA -power mW
set_time_format -unit ns -decimal_places 3

create_clock -name sysclk -period 62.5 [get_ports sysclk]

# E T=500ns
# 250ns E_raw edge to edge
# 40ns CS setup time on PIA, TMR, ACIA, ROM, RAM
# 110ns E falling edge to cpu addr
# 25ns budget due to 74hct125 skew between gates and our shitty clock/board design

# CPU address and bus state to perif chip selects
# 250 - 40 - 110 - 25 = 75ns
set_max_delay -from [get_ports {cpu_a* cpu_ba cpu_bs}] -to [get_ports {pia_cs_n tmr_cs_n acia_cs_n}] 75

# CPU address, R/~W, and bus state to rom chip select
# 250ns t_CE access time
# 500 - 110 - 40 - 250 = 100
set_max_delay -from [get_ports {cpu_r_w_n cpu_a* cpu_ba cpu_bs}] -to [get_ports {rom_cs_n}] 100

# CPU address, R/~W, and bus state to ram chip select
# 70ns t_CO access time
# 70ns t_AA addr to valid data
# 500 - 110 - 40 - 70 = 280
set_max_delay -from [get_ports {cpu_r_w_n cpu_a* cpu_ba cpu_bs}] -to [get_ports {ram_cs_n}] 280

# CPU address and bus state to external address
# 375ns E falling edge to ADRSTB
# 4.5ns t_C01 EPM7128 GCLK to out delay
# 12ns worst case 74LS245 prop delay
# 35ns ARDSTB setup time
# 375 - 4.5 - 110 - 25 - 4.5 - 12 - 35 = 184
set_max_delay -from [get_ports {cpu_a* cpu_ba cpu_bs}] -to [get_ports {ext_a*}] 184

# CPU address and R/~W to STE control signals
set_max_delay -from [get_ports {cpu_a* cpu_r_w_n}] -to [get_ports {cm1 cm0 ste_r_w_n}] 184

# CPU R/~W and bus access to wr
# 250ns E edge to edge
# 110ns t_AD E falling edge to R/~W
# 250 - 110 - 25 - 4.5 = 110.5
set_max_delay -from [get_ports {cpu_r_w_n cpu_ba}] -to [get_ports {wr_n}] 110.5

# CPU addr to config perif data
# 500 - 110 - 40 = 350
set_max_delay -from [get_ports {cpu_a*}] -to [get_ports {d7 d7 d5 d4 d3 d2 d1 d0}] 350

