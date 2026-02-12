SOURCES = Testbench.vhd
SIM_TOP = Testbench

all: run

analyze:
	ghdl -a --std=08 $(SOURCES)

elaborate: analyze
	ghdl -e --std=08 $(SIM_TOP)

run: elaborate
	ghdl -r --std=08 $(SIM_TOP) --vcd=wave.vcd --stop-time=100ns

view: run
	gtkwave wave.vcd

clean:
	ghdl --clean
	rm -f wave.vcd
	rm -f work-obj93.cf
