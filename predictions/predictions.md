# Pre-Sweep Predictions (P1-P4)

- **P1 (Area & utilization):** A small UART block on `sky130hd` will be relatively compact compared to larger blocks, and tightening clock period will increase buffer/sizing cells and area slightly.
- **P2 (Timing / WNS / TNS):** At relaxed clock periods (such as `10.0 ns`), timing should meet easily; pushing to much shorter clock periods will eventually show negative slack.
- **P3 (Power):** Dynamic power will scale up as clock frequency increases (shorter period) and with higher switching activity.
- **P4 (Sweep trade-off / knee):** Tightening clock period past the logic/datapath delay knee will cause sharp timing degradation or routing/cell-density pressure before area changes dramatically.
