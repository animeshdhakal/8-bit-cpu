# 8-bit CPU

This is a simple 8-bit CPU inspired by the Ben Eater 8-Bit Computer series, implemented in VHDL. It features a minimal instruction set with 5 basic instructions.

## Instructions

### LDA (Load A) - Load value from memory into Register A
Loads the value at the specified memory address into the accumulator (Register A).

**Usage**: `LDA MEMORY_ADDRESS`

**Opcode:** `0001`

---

### ADD (Add) - Add value from memory to Register A
Adds the value at the specified memory address to the accumulator and stores the result in Register A.

**Usage**: `ADD MEMORY_ADDRESS`

**Opcode:** `0010`

---

### SUB (Subtract) - Subtract value from memory from Register A
Subtracts the value at the specified memory address from the accumulator and stores the result in Register A.

**Usage**: `SUB MEMORY_ADDRESS`

**Opcode:** `0011`

---

### OUT (Output) - Output value from Register A
Outputs the current value in Register A to the output register for display.

**Usage**: `OUT`

**Opcode:** `1110`

---

### HLT (Halt) - Stop execution
Halts program execution by stopping the clock.

**Usage**: `HLT`

**Opcode:** `1111`

---

## Instruction Format

Each instruction is 8 bits:
- **Upper 4 bits:** Opcode
- **Lower 4 bits:** Memory address (for instructions that use it)

Example: `0001 1010` = LDA 10 (Load from memory address 10)

## Architecture Overview

- **8-bit data bus**
- **4-bit address bus** (16 bytes of RAM)
- **Registers:** Accumulator (A), Program Counter (PC), Instruction Register (IR), Memory Address Register (MAR)
- **ALU:** Supports addition and subtraction
- **Control Unit:** Microcode-based instruction decoder
