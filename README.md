# UART Physical Design (`sky130hd`)

SSA IIT BOMBAY Winter Semiconductor School project I-1.

## Repository Layout
- `rtl/` — UART RTL sources
- `tb/` — Consolidated regression testbench (`F1–F6`)
- `flow/` — `config.mk`, `constraint.sdc`, and `sweep.sh`
- `predictions/` — Timestamped pre-sweep predictions (`predictions.md` initial blind guess; `p1_p4.md` revised pre-sweep predictions)
- `results/` — Simulation logs, `sweep_matrix_results.md`, `report_week2.md`, and `layout.png`

## Reproduce Simulation & Baseline
Run from the repo root inside WSL2 Ubuntu 24.04 (Yosys 0.63.0, OpenROAD 26Q3-771):

## PREDICTION
predictions.md was my initial blind guess (8–10 ns), and p1_p4.md was my revised prediction (2.5 ns) after the 5.0 ns pilot runs at 35/55/65%, right before the final 12-run sweep on 30/45/60%.

```bash
# Check git status and relative SDC path
grep SDC_FILE flow/config.mk
git status

# Review baseline reports and logs
ls -la results/
```

## AI Usage & Disclosure
As a second-year Electrical Engineering student whose coursework so far covers digital systems (and not yet physical design, static timing analysis, or VLSI), I used AI to help draft the initial P1–P4 sweep predictions (`predictions/p1_p4.md`), scaffold scripts/documentation, and troubleshoot OpenROAD-flow-scripts/Crucible environment errors. After the initial AI-assisted draft, I checked the predictions against the `5.0 ns` pilot runs and actual OpenROAD logs, tightening `P1` from the blind `8–10 ns` draft (`predictions/predictions.md`) down to `2.5 ns` (`predictions/p1_p4.md`) and adjusting the final sweep matrix to `30/45/60%` utilization. All timing, area, power, DRC, and failure results in this repository come directly from the actual tool logs and reports.

## Final I-1 Summary (Dec 29)
- **Key artifacts:** `results/report_week2.md`, `results/sweep_matrix_results.md`, `results/critical_paths.md`, `results/area_vs_period.png`, `flow/constraint_2.2ns.sdc`, `flow/constraint_2.3ns.sdc` (`2.3ns` unused/unverified in the report).
- **Grid timing:** `2.5 ns` passes across 30%, 45%, and 60% utilization (0 DRC); at `1.8 ns`, `u45_1.8ns` fails setup (`-0.36 ns`), while `u30_1.8ns` (`ANT-0008`) and `u60_1.8ns` (`DPL-0033`) fail earlier.
- **Held-out (`u50_2.2ns`):** Passed setup (`0.00 ns` MET) and hold (`0.03 ns` MET, 0 DRC), contradicting `predictions/week3_heldout.md`.
- **Power & area:** At 45% utilization, power rises `2.14×` (`2.75 mW` → `5.88 mW` from `5.0 ns` to `2.5 ns`); reported area stayed flat per utilization bucket.
- **Known blockers:** `6_1_merge.gds` blocked by missing Python `klayout`; fresh `make route` isolation blocked by missing `write_liberty_binary` in the Crucible binary.
