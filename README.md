# 16-bit Single-Cycle MIPS Processor in VHDL

A compact 16-bit single-cycle MIPS processor implemented in VHDL for Intel/Altera FPGA devices. The design demonstrates the fundamental datapath and control flow of a processor in which each instruction completes within one clock cycle.

## Features

- 16-bit datapath
- Single-cycle processor architecture
- Eight 16-bit general-purpose registers
- Arithmetic and logic unit with addition, subtraction, AND, OR, and set-less-than operations
- Instruction and data memory
- Branch, jump, jump-and-link, and jump-register support
- Automated VHDL testbench
- Quartus timing constraint for a 20 MHz clock

## Supported Instructions

| Category | Instructions |
|---|---|
| Register operations | `add`, `sub`, `and`, `or`, `jr` |
| Immediate operations | `addi`, `sltiu` |
| Memory operations | `lw`, `sw` |
| Control flow | `beq`, `j`, `jal` |

This processor uses a simplified 16-bit instruction format and is not binary-compatible with the standard 32-bit MIPS architecture.

## Architecture

The processor contains the following main components:

- Program Counter
- Instruction Memory
- Control Unit
- Register File
- ALU Control
- Arithmetic and Logic Unit
- Data Memory
- Branch and Jump Logic
- Write-Back Multiplexer

The top-level entity is defined in `MIPS_VHDL.vhd`. Its external outputs expose the current program counter and ALU result for simulation or FPGA debugging.

## Project Structure

| File | Description |
|---|---|
| `MIPS_VHDL.vhd` | Top-level processor and datapath integration |
| `control_unit_VHDL.vhd` | Main instruction decoder and control signal generator |
| `ALU_Control_VHDL.vhd` | ALU operation decoder |
| `ALU_VHDL.vhd` | Arithmetic and logic unit |
| `register_file_VHDL.vhd` | Eight-register file |
| `Instruction_Memory_VHDL.vhd` | Program ROM |
| `Data_Memory_VHDL.vhd` | Data RAM |
| `tb_MIPS_VHDL.vhd` | Automated simulation testbench |
| `MIPS_VHDL.qpf` | Quartus project file |
| `MIPS_VHDL.qsf` | Quartus project settings |
| `MIPS_VHDL.sdc` | Clock timing constraint |

## Requirements

- Intel Quartus II 13.0 SP1 or a compatible Quartus release
- ModelSim-Altera or another VHDL simulator
- Cyclone II `EP2C20F484C7`, or another FPGA device selected in the project settings

## Compilation

1. Open `MIPS_VHDL.qpf` in Quartus.
2. Confirm that `MIPS_VHDL` is selected as the top-level entity.
3. Select the FPGA device used by your development board.
4. Run **Processing > Start Compilation**.
5. Review the compilation and timing reports before programming the FPGA.

## Simulation

1. Open the Quartus project.
2. Run **Tools > Run Simulation Tool > RTL Simulation**.
3. In ModelSim, run:

```text
run 2 us
```

The testbench checks reset behavior, program-counter progression and alignment, loop execution, branching, ALU output, and simulation timeout conditions. A failing assertion is reported with a `FAIL` message.

## FPGA Output

A successful Quartus compilation generates the programming file required for the selected FPGA device. Pin assignments must be configured for the specific development board before hardware deployment.

## Attribution

The original source comments reference the single-cycle MIPS processor project published by [FPGA4Student](https://www.fpga4student.com/2017/09/vhdl-code-for-mips-processor.html). This repository retains that attribution.

**Femiel JM T — 14S22002**
