# Critical-Path Timing Excerpts (sky130hd UART)

Source reports: `~/OpenROAD-flow-scripts/flow/reports/sky130hd/uart/<variant>/6_finish.rpt`

## Tightest Passing Sweep Run (`u45_2.5ns`)
- **Module:** `uart_rx`
- **Startpoint:** `uart_rx_inst.prescale_reg[9]$_SDFFE_PP0P_`
- **Endpoint:** `uart_rx_inst.bit_cnt[2]$_SDFFE_PP0P_`
- **Setup slack:** `0.13 ns` (MET)
- **Hold check:** `0` violations (worst hold path `uart_rx_inst.prescale_reg[9]$_SDFFE_PP0P_` -> `uart_rx_inst.bit_cnt[2]$_SDFFE_PP0P_`, `0.13 ns` MET)

## First Failing Sweep Run (`u45_1.8ns`)
- **Module:** `uart_rx`
- **Startpoint:** `uart_rx_inst.prescale_reg[9]$_SDFFE_PP0P_`
- **Endpoint:** `uart_rx_inst.data_reg[1]$_SDFFCE_PP0P_`
- **Setup slack:** `-0.36 ns` (VIOLATED)
- **Hold check:** `0` violations (worst hold path `uart_rx_inst.prescale_reg[9]$_SDFFE_PP0P_` -> `uart_rx_inst.data_reg[1]$_SDFFCE_PP0P_`, `-0.36 ns` VIOLATED)

## Held-Out Run (`u50_2.2ns`)
- **Module:** `uart` / `uart_rx`
- **Startpoint:** `prescale[1]` (input port)
- **Endpoint:** `uart_rx_inst.prescale_reg[12]$_SDFFE_PP0P_`
- **Setup slack:** `0.00 ns` (MET)
- **Hold check:** `0` violations (worst hold path `uart_rx_inst.prescale_reg[9]$_SDFFE_PP0P_` -> `uart_rx_inst.data_reg[6]$_SDFFCE_PP0P_`, `0.03 ns` MET)
