export DESIGN_NAME = uart
export PLATFORM = sky130hd

export VERILOG_FILES = \
  $(DESIGN_HOME)/src/$(DESIGN_NICKNAME)/uart.v \
  $(DESIGN_HOME)/src/$(DESIGN_NICKNAME)/uart_tx.v \
  $(DESIGN_HOME)/src/$(DESIGN_NICKNAME)/uart_rx.v

export SDC_FILE  ?= $(dir $(abspath $(lastword $(MAKEFILE_LIST))))constraint.sdc
export CORE_UTILIZATION  ?= 45
