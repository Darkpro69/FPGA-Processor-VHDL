# Reconstructed processor functional testbench

`tb_processor.vhd` is a self-checking **simulation**, written to validate the reconstructed source code against the nine-state FSM and ALU microcode/results listed in the Lab 6 report.

It checks the operand registers, nine FSM state transitions, one-hot operation codes, nine ALU_1 operations, nine ALU_2 operations, ALU_3 preservation of the original ALU operations, and even/odd display output.

## GHDL (VHDL-2008) example

From the repository root:

```bash
ghdl -a --std=08 vhdl/Latch1.vhd vhdl/Latch2.vhd vhdl/FSM.vhd \
  vhdl/decod3x8.vhd vhdl/decod4x16.vhd \
  vhdl/ALU_1.vhd vhdl/ALU_2.vhd vhdl/ALU_3.vhd \
  vhdl/sseg_hex.vhd vhdl/sseg_yesno.vhd vhdl/FPGA_Processor.vhd \
  simulation/tb_processor.vhd

ghdl -e --std=08 tb_processor
ghdl -r --std=08 tb_processor --stop-time=150ns --wave=processor.ghw
```

The testbench is **new**, not the original Quartus simulation. The code has not yet been recompiled on the user's Quartus installation or exercised on the real DE2 board. The `.ghw` file is optional generated simulation output.
