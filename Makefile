SOURCES = ALU.vhd DataRegister.vhd Memory.vhd ProgramCounter.vhd MemoryAddressRegister.vhd ControlUnit.vhd InstructionRegister.vhd CPU.vhd Testbench.vhd 
SIM_TOP = Testbench
BUILD_DIR = build

all: run

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

analyze: $(BUILD_DIR)
	ghdl -a --std=08 --workdir=$(BUILD_DIR) $(SOURCES)

elaborate: analyze
	ghdl -e --std=08 --workdir=$(BUILD_DIR) -o $(BUILD_DIR)/testbench $(SIM_TOP)

run: elaborate
	$(BUILD_DIR)/testbench --vcd=$(BUILD_DIR)/wave.vcd --stop-time=500ns

view: run
	gtkwave $(BUILD_DIR)/wave.vcd

clean:
	ghdl --clean --workdir=$(BUILD_DIR)
	rm -rf $(BUILD_DIR)
