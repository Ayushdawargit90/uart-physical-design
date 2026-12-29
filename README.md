# UART Physical Design (`sky130hd`)

SSA IIT BOMBAY Winter Semiconductor School project I-1.

## Repository Layout
- `rtl/` — UART RTL sources
- `tb/` — Consolidated regression testbench (`F1–F6`)
- `flow/` — `config.mk`, `constraint.sdc`, `constraint_2.2ns.sdc`, `constraint_2.3ns.sdc` (`2.3ns` unused in report), and `sweep.sh`
- `predictions/` — Timestamped pre-sweep predictions (`predictions.md` initial blind guess; `p1_p4.md` revised pre-sweep predictions; `week3_heldout.md` held-out `u50_2.2ns` prediction)
- `results/` — Simulation logs, `sweep_matrix_results.md`, `critical_paths.md`, `area_vs_period.png`, `report_week2.md`, and `layout.png`

## Reproduce Simulation & Baseline
Run from the repo root inside WSL2 Ubuntu 24.04 (Yosys 0.63.0, OpenROAD 26Q3-771):

```bash
# Check git status and relative SDC path
grep SDC_FILE flow/config.mk
git status

# Review baseline reports and logs
ls -la results/
```

## Predictions & Held-Out Check
predictions/predictions.md was the initial blind guess (8–10 ns), and predictions/p1_p4.md was the revised prediction (2.5 ns) after the 5.0 ns pilot runs at 35/55/65%, right before the 12-run sweep on 30/45/60%.

P1 check: 2.5 ns passes across all three utilizations (WNS +0.04, +0.13, +0.04 ns, 0 DRC); 2.5 ns predicted vs. ~2.37 ns effective (2.5 - 0.13 ns) is within ~5% (inside the 10% tolerance).

Held-out (u50_2.2ns): predictions/week3_heldout.md predicted setup failure, but u50_2.2ns passed setup (0.00 ns MET), hold (0.03 ns MET), and DRC (0 violations).

A few limits to note: the `Area` column in `results/sweep_matrix_results.md` is die/core area (14699.10, 9819.42, 7291.99 µm²), not final stdcell area. At 1.8 ns, only `u45_1.8ns` reached timing signoff and failed setup (-0.36 ns); `u30_1.8ns` hit `ANT-0008` and `u60_1.8ns` hit `DPL-0033`. Also, `6_1_merge.gds` failed due to a missing Python `klayout` module, and a clean isolated `make route` failed because this Crucible binary lacks `write_liberty_binary`.

## AI Usage & Disclosure
As a second-year Electrical Engineering student whose coursework so far covers digital systems (and not yet physical design, static timing analysis, or VLSI), I used AI to help draft the initial P1–P4 sweep predictions (predictions/p1_p4.md), scaffold scripts/documentation, and troubleshoot OpenROAD-flow-scripts/Crucible environment errors. All timing, area, power, DRC, and failure results in this repository—including the held-out u50_2.2ns pass (0.00 ns setup, 0.03 ns hold, 0 DRC)—come directly from the actual OpenROAD 6_finish.rpt reports and tool logs.
