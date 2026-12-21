# I-1 Week 2 Summary (sky130hd UART)

- **Predictions:** Committed in `predictions/p1_p4.md` prior to the `30/45/60%` × `5.0/3.5/2.5/1.8 ns` sweep (`u35/u55/u65_5ns` noted as earlier pilot runs).
- **Timing closure:** 2.5 ns passes at 30%, 45%, and 60% (`WNS` +0.04, +0.13, +0.04 ns; 0 DRC lines). At 1.8 ns, `u45_1.8ns` fails setup (`WNS = -0.36 ns`, `TNS = -13.04 ns`), `u30_1.8ns` fails in `5_1_grt.log` (`ANT-0008`), and `u60_1.8ns` fails in `4_1_cts.log` (`DPL-0033`).
- **Scorecard:** P1 wrong (2.5 ns was conservative); P2 partially right (area fixed per util, power rose ~3.5×); P3 partially right (`uart_tx` led at 5.0/3.5 ns, `uart_rx` surfaced at tightest runs); P4 partially right (hold excerpts stayed positive; 1.8 ns hit `ANT-0008` / `DPL-0033`).
- **Artifacts:** `results/sweep_matrix.tsv`, `results/sweep_matrix_enriched.tsv`, `results/f1_f6.log`, `results/layout.png` (note: `6_1_merge.gds` blocked by missing Python `klayout` module).
