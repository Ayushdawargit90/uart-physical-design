# Pre-Sweep Predictions (P1-P4)

- **P1:** Around 8 ns to 10 ns at 45% utilization. UART is a small design, so moderate clock periods should pass easily, and setup timing will likely start failing once I go below 10 ns.
- **P2:** Reducing the clock period will slightly increase the cell area (by around 5% to 15%) because the tool will use bigger cells and add buffers to meet timing. Changing the utilization percentage mainly changes the overall die size (lower utilization gives a larger die), while the actual cell area stays almost the same unless congestion forces some resizing.
- **P3:** Probably `uart_rx`, specifically along the receive bit-timing counter, state-machine control logic, and shift-register path between flip-flops.
- **P4:** hold fixing will probably still add a few buffers on short paths between flip-flops even at the tightest clock period.
