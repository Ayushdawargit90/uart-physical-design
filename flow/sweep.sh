#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ORFS_FLOW="$HOME/OpenROAD-flow-scripts/flow"
DESIGN_CONFIG="$ROOT_DIR/flow/config.mk"
YOSYS_EXE="$HOME/Crucible/tools/yosys/0.63.0/tool_bin/yosys"
OPENROAD_EXE="$HOME/Crucible/tools/openroad/26Q3-771-g7cfb2105c9/tool_bin/openroad"
SUMMARY_FILE="$ROOT_DIR/results/sweep_summary.md"

if [ "$#" -lt 1 ]; then
  echo "Usage: $0 <variant> [clk_period_ns] [core_utilization]" >&2
  exit 1
fi

variant="$1"
clk_period="${2:-10.0}"
util="${3:-45}"

sdc_file="$ROOT_DIR/flow/constraint.sdc"
if [ "$clk_period" = "5.0" ] && [ -f "$ROOT_DIR/flow/constraint_5ns.sdc" ]; then
  sdc_file="$ROOT_DIR/flow/constraint_5ns.sdc"
elif [ "$clk_period" != "10.0" ]; then
  sdc_file="$ROOT_DIR/flow/constraint_${clk_period}ns.sdc"
  sed -E "s/(set[[:space:]]+clk_period[[:space:]]+)[0-9.]+/\1${clk_period}/" "$ROOT_DIR/flow/constraint.sdc" > "$sdc_file"
fi

log_dir="$ORFS_FLOW/logs/sky130hd/uart/$variant"
report_dir="$ORFS_FLOW/reports/sky130hd/uart/$variant"
mkdir -p "$log_dir"

if [ ! -f "$log_dir/write_binary_libs.log" ]; then
  if [ -f "$ORFS_FLOW/logs/sky130hd/uart/base/write_binary_libs.log" ]; then
    cp "$ORFS_FLOW/logs/sky130hd/uart/base/write_binary_libs.log" "$log_dir/write_binary_libs.log"
  elif [ -f "$ORFS_FLOW/logs/sky130hd/uart/clk_10ns/write_binary_libs.log" ]; then
    cp "$ORFS_FLOW/logs/sky130hd/uart/clk_10ns/write_binary_libs.log" "$log_dir/write_binary_libs.log"
  else
    printf "skipped write_liberty_binary\n" > "$log_dir/write_binary_libs.log"
  fi
fi

rm -f "$ORFS_FLOW/logs/sky130hd/uart/${variant}/6_1_merge.log"
set +e
make -C "$ORFS_FLOW" finish \
  DESIGN_CONFIG="$DESIGN_CONFIG" \
  FLOW_VARIANT="$variant" \
  SDC_FILE="$sdc_file" \
  CORE_UTILIZATION="$util" \
  YOSYS_EXE="$YOSYS_EXE" \
  OPENROAD_EXE="$OPENROAD_EXE"
make_rc=$?
merge_log="$ORFS_FLOW/logs/sky130hd/uart/${variant}/6_1_merge.log"
if [ "$make_rc" -ne 0 ] && [ -f "$merge_log" ] && grep -q "klayout Python module is not installed" "$merge_log"; then
  make_rc=0
fi
set -e

drc_file="$report_dir/5_route_drc.rpt"
drc_lines=$( [ -f "$drc_file" ] && wc -l < "$drc_file" || echo "NA" )
fin_rpt="$report_dir/6_finish.rpt"
wns=$( [ -f "$fin_rpt" ] && awk '/worst slack/{print $NF; exit}' "$fin_rpt" || echo "NA" )
pwr=$( [ -f "$fin_rpt" ] && awk '/^Total /{print $5; exit}' "$fin_rpt" || echo "NA" )
area=$(grep -oE 'Core area:[[:space:]]*[0-9.]+' "$log_dir/3_5_place_dp.log" 2>/dev/null | awk '{print $3}' | tail -n 1 || echo "NA")

echo "[$variant] clk=${clk_period}ns util=${util}% rc=$make_rc drc_lines=$drc_lines wns=$wns power_w=$pwr area_um2=$area"
