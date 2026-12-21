# sweep_matrix_enriched

| variant | clk_ns | util_pct | drc_lines | power_w | area_um2 | wirelength | synth_cells | wns_max | worst_slack | tns_max | status | path_excerpt |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| u30_5.0ns | 5.0 | 30 | 0 | 3.01e-03 | 14699.10 | NA | NA | 1.69 | NA | 0.00 | OK | Startpoint: uart_tx_inst.txd_reg$_SDFFE_PP1P_ | Endpoint: uart_tx_inst.txd_reg$_SDFFE_PP1P_ | 0.47   slack (MET) |
| u45_5.0ns | 5.0 | 45 | 0 | 2.75e-03 | 9819.42 | NA | NA | 1.82 | NA | 0.00 | OK | Startpoint: uart_tx_inst.prescale_reg[7]$_SDFFE_PP0P_ | Endpoint: uart_tx_inst.prescale_reg[7]$_SDFFE_PP0P_ | 0.48   slack (MET) |
| u60_5.0ns | 5.0 | 60 | 0 | 2.77e-03 | 7291.99 | NA | NA | 1.75 | NA | 0.00 | OK | Startpoint: uart_tx_inst.prescale_reg[7]$_SDFFE_PP0P_ | Endpoint: uart_tx_inst.prescale_reg[7]$_SDFFE_PP0P_ | 0.48   slack (MET) |
| u30_3.5ns | 3.5 | 30 | 0 | 4.23e-03 | 14699.10 | NA | NA | 0.73 | NA | 0.00 | OK | Startpoint: uart_tx_inst.txd_reg$_SDFFE_PP1P_ | Endpoint: uart_tx_inst.txd_reg$_SDFFE_PP1P_ | 0.47   slack (MET) |
| u45_3.5ns | 3.5 | 45 | 0 | 3.89e-03 | 9819.42 | NA | NA | 0.57 | NA | 0.00 | OK | Startpoint: uart_tx_inst.prescale_reg[7]$_SDFFE_PP0P_ | Endpoint: uart_tx_inst.prescale_reg[7]$_SDFFE_PP0P_ | 0.47   slack (MET) |
| u60_3.5ns | 3.5 | 60 | 0 | 4.04e-03 | 7291.99 | NA | NA | 0.74 | NA | 0.00 | OK | Startpoint: uart_tx_inst.txd_reg$_SDFFE_PP1P_ | Endpoint: uart_tx_inst.txd_reg$_SDFFE_PP1P_ | 0.48   slack (MET) |
| u30_2.5ns | 2.5 | 30 | 0 | 6.22e-03 | 14699.10 | NA | NA | 0.04 | NA | 0.00 | OK | Startpoint: uart_tx_inst.txd_reg$_SDFFE_PP1P_ | Endpoint: uart_tx_inst.txd_reg$_SDFFE_PP1P_ | 0.47   slack (MET) |
| u45_2.5ns | 2.5 | 45 | 0 | 5.88e-03 | 9819.42 | NA | NA | 0.13 | NA | 0.00 | OK | Startpoint: uart_tx_inst.txd_reg$_SDFFE_PP1P_ | Endpoint: uart_tx_inst.txd_reg$_SDFFE_PP1P_ | 0.47   slack (MET) |
| u60_2.5ns | 2.5 | 60 | 0 | 5.91e-03 | 7291.99 | NA | NA | 0.04 | NA | 0.00 | OK | Startpoint: rst (input port clocked by vclk_core_clock) | Endpoint: uart_rx_inst.prescale_reg[11]$_SDFFE_PP0P_ | 0.45   slack (MET) |
| u30_1.8ns | 1.8 | 30 | NA | NA | 14699.10 | NA | NA | NA | NA | NA | 5_1_grt.log: Error: run_step.tcl, 31 ANT-0008 | NA |
| u45_1.8ns | 1.8 | 45 | 0 | 1.07e-02 | 9819.42 | NA | NA | -0.36 | NA | -13.04 | OK | Startpoint: rst (input port clocked by vclk_core_clock) | Endpoint: uart_rx_inst.prescale_reg[6]$_SDFFE_PP0P_ | 0.46   slack (MET) |
| u60_1.8ns | 1.8 | 60 | NA | NA | 7291.99 | NA | NA | NA | NA | NA | 4_1_cts.log: Error: run_step.tcl, 31 DPL-0033 | NA |
| u45_2.0ns | 2.0 | 45 | NA | NA | NA | NA | NA | 9819.42 | NA | NA | 5_1_grt.log: Error: run_step.tcl, 31 ANT-0008 | NA |
