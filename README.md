# UART Physical Design (`sky130hd`)

SSA IIT BOMBAY Winter Semiconductor School project I-1.

## Repository Layout
- `rtl/` — UART RTL sources
- `tb/` — Consolidated regression testbench (`F1–F6`)
- `flow/` — `config.mk` and `constraint.sdc`
- `predictions/predictions.md` — Timestamped pre-sweep predictions (`P1–P4`)
- `report/` & `results/` — Simulation logs, timing/area reports, and layout captures

## Reproduce Simulation & Baseline
Run from the repo root inside WSL2 Ubuntu 24.04 (Yosys 0.63.0, OpenROAD 26Q3-771):

```bash
# Check git status and relative SDC path
grep SDC_FILE flow/config.mk
git status

# Review baseline reports and logs
ls -la report/ results/

## AI-Use Statement
AI tools were used for troubleshooting, initial scaffolding of the testbench/configs, and documentation. All simulations, OpenROAD runs, and verifications were executed locally.
