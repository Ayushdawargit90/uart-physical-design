# UART Physical Design (`sky130hd`)

OpenROAD-flow-scripts (`26Q3-771-g7cfb2105c9`) + Yosys (`0.63.0`) sweep and held-out evaluation for UART on `sky130hd` without modifying core ORFS scripts.

## Key Artifacts
- `results/report_week2.md` — P1–P4 scorecard, signoff summary, and toolchain blocker notes
- `results/sweep_matrix_results.md` — 12-run `30/45/60%` × `5.0/3.5/2.5/1.8 ns` sweep plus `u45_2.0ns` and `u50_2.2ns`
- `results/critical_paths.md` — critical-path excerpts from `6_finish.rpt` (`u45_2.5ns`, `u45_1.8ns`, `u50_2.2ns`)
- `results/area_vs_period.png` — area vs. clock period plot (flat per-utilization segments from the sweep table)
- `flow/constraint_2.2ns.sdc`, `flow/constraint_2.3ns.sdc` — extra SDC constraints (`2.3ns` unused/unverified in the report)

## Headline Takeaways
- **Grid timing:** `2.5 ns` passes across 30%, 45%, and 60% utilization (0 DRC); at `1.8 ns`, `u45_1.8ns` fails setup (`-0.36 ns`), while `u30_1.8ns` (`ANT-0008`) and `u60_1.8ns` (`DPL-0033`) fail earlier.
- **Held-out (`u50_2.2ns`):** Passed setup (`0.00 ns` MET) and hold (`0.03 ns` MET, 0 DRC), contradicting the earlier `predictions/week3_heldout.md` expectation.
- **Power & area:** At 45% utilization, power rises `2.14×` (`2.75 mW` → `5.88 mW` from `5.0 ns` to `2.5 ns`); reported area stayed flat per utilization bucket.
- **Known blockers:** `6_1_merge.gds` blocked by missing Python `klayout`; fresh `make route` isolation blocked by missing `write_liberty_binary` in the Crucible binary.
