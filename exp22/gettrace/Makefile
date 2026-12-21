SIM_RUN_DIR := $(CURDIR)/gettrace.sim/sim_1/behav/iverilog
VERILOG_SOURCES := $(wildcard src/*.v src/*/*.v)

IVERILOG_BIN := $(SIM_RUN_DIR)/gettrace
VERILATOR_MDIR ?= $(CURDIR)/gettrace.sim/sim_1/behav/verilator
VERILATOR_BIN := $(VERILATOR_MDIR)/gettrace

.PHONY: iverilog iverilog-perf verilator verilator-build verilator-run verilator-perf verilator-perf-run perf-traces clean

iverilog: $(IVERILOG_BIN)
	cd "$(SIM_RUN_DIR)" && vvp ./gettrace

iverilog-perf: $(IVERILOG_BIN)
	cd "$(SIM_RUN_DIR)" && vvp ./gettrace +SWITCH=ff +TRACE=../../../../golden_trace_coremark.txt
	cp -f "$(CURDIR)/golden_trace_coremark.txt" "$(CURDIR)/golden_trace.txt"
	cd "$(SIM_RUN_DIR)" && vvp ./gettrace +SWITCH=fe +TRACE=../../../../golden_trace_dhrystone.txt

$(IVERILOG_BIN): $(VERILOG_SOURCES)
	mkdir -p "$(SIM_RUN_DIR)"
	iverilog -Wall -o "$@" $(VERILOG_SOURCES)

verilator: $(VERILATOR_BIN)
	mkdir -p "$(SIM_RUN_DIR)"
	cd "$(SIM_RUN_DIR)" && "$(VERILATOR_BIN)"

verilator-build: $(VERILATOR_BIN)

verilator-run:
	test -x "$(VERILATOR_BIN)"
	mkdir -p "$(SIM_RUN_DIR)"
	cd "$(SIM_RUN_DIR)" && "$(VERILATOR_BIN)"

verilator-perf: $(VERILATOR_BIN)
	$(MAKE) verilator-perf-run VERILATOR_MDIR="$(VERILATOR_MDIR)"

verilator-perf-run:
	test -x "$(VERILATOR_BIN)"
	mkdir -p "$(SIM_RUN_DIR)"
	cd "$(SIM_RUN_DIR)" && "$(VERILATOR_BIN)" +SWITCH=ff +TRACE=../../../../golden_trace_coremark.txt
	cp -f "$(CURDIR)/golden_trace_coremark.txt" "$(CURDIR)/golden_trace.txt"
	cd "$(SIM_RUN_DIR)" && "$(VERILATOR_BIN)" +SWITCH=fe +TRACE=../../../../golden_trace_dhrystone.txt

perf-traces: verilator-perf

$(VERILATOR_BIN): $(VERILOG_SOURCES)
	mkdir -p "$(VERILATOR_MDIR)"
	verilator \
		--binary \
		--timing \
		-Wall \
		-Wno-fatal \
		--top-module tb_top \
		--Mdir "$(VERILATOR_MDIR)" \
		-o gettrace \
		$(VERILOG_SOURCES)

clean:
	rm -rf gettrace.sim
	rm -f golden_trace.txt golden_trace_*.txt
