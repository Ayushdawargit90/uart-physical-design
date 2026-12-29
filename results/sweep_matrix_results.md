# Sweep Matrix Results

## 12-Run Sweep (4 periods × 3 utilizations)

| Variant | Clock (ns) | Util (%) | Area (µm²) | Power (mW) | WNS (ns) | TNS (ns) | DRC | Status / Failure Reason |
| --- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | --- |
| u30_5.0ns | 5.0 | 30 | 14699.10 | 3.01 | +1.69 | 0.00 | 0 | PASS |
| u45_5.0ns | 5.0 | 45 | 9819.42 | 2.75 | +1.82 | 0.00 | 0 | PASS |
| u60_5.0ns | 5.0 | 60 | 7291.99 | 2.77 | +1.75 | 0.00 | 0 | PASS |
| u30_3.5ns | 3.5 | 30 | 14699.10 | 4.23 | +0.73 | 0.00 | 0 | PASS |
| u45_3.5ns | 3.5 | 45 | 9819.42 | 3.89 | +0.57 | 0.00 | 0 | PASS |
| u60_3.5ns | 3.5 | 60 | 7291.99 | 4.04 | +0.74 | 0.00 | 0 | PASS |
| u30_2.5ns | 2.5 | 30 | 14699.10 | 6.22 | +0.04 | 0.00 | 0 | PASS |
| u45_2.5ns | 2.5 | 45 | 9819.42 | 5.88 | +0.13 | 0.00 | 0 | PASS |
| u60_2.5ns | 2.5 | 60 | 7291.99 | 5.91 | +0.04 | 0.00 | 0 | PASS |
| u30_1.8ns | 1.8 | 30 | 14699.10 | NA | NA | NA | NA | FAIL: `5_1_grt.log` `ANT-0008` |
| u45_1.8ns | 1.8 | 45 | 9819.42 | 10.70 | -0.36 | -13.04 | 0 | DRC OK, SETUP FAIL |
| u60_1.8ns | 1.8 | 60 | 7291.99 | NA | NA | NA | NA | FAIL: `4_1_cts.log` `DPL-0033` |

## Held-Out Run

| Variant | Clock (ns) | Util (%) | Area (µm²) | Power (mW) | WNS (ns) | TNS (ns) | DRC | Status / Failure Reason |
| --- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | --- |
| u45_2.0ns | 2.0 | 45 | 9819.42 | NA | NA | NA | NA | FAIL: `5_1_grt.log` `ANT-0008` |
| u50_2.2ns | 2.2 | 50 | NA | NA | +0.00 | NA | 0 | PASS (contradicts week3_heldout.md prior; hold 0.03 ns MET) |


