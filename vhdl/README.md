# Reconstructed Lab 6 VHDL Modules

These are **new VHDL recreations** based on the COE328 Lab 6 report and earlier lab discussions, **not the original submitted Quartus files**.

| File | Role |
| --- | --- |
| `Latch1.vhd` and `Latch2.vhd` | 8-bit input registers, rising-edge capture, asynchronous active-low reset |
| `FSM.vhd` | Nine-state control sequence and digit output |
| `decod3x8.vhd` | 3-to-8 one-hot decoder |
| `decod4x16.vhd` | Two decoder instances producing 16 operation bits |
| `ALU_1.vhd` | Original ALU instruction set |
| `ALU_2.vhd` | Nine modified ALU functions |
| `ALU_3.vhd` | Original ALU functions plus even/odd condition |
| `sseg_hex.vhd` | 7-segment hexadecimal output |
| `sseg_yesno.vhd` | 7-segment y/n output |
| `FPGA_Processor.vhd` | New integrated processor top-level for testing |

## Key design details

- `OP` uses descending 16-bit positions to match the report: S0=`8000` through S8=`0080`.
- `R2 & R1` combines the high and low four-bit ALU output nibbles.
- `ALU_Mode` selects ALU_1 (`00`), ALU_2 (`01`), or ALU_3 (`10`).
- `HEX0`–`HEX5` are active-low outputs, with `HEX4` displaying y/n during ALU_3 mode.
- `Resetn` is asynchronous and active-low.
- The unused `data_in` input is preserved for compatibility with the documented FSM interface.
- The original lab integrated modules through Quartus block diagrams. The unified VHDL top-level is a **new reconstruction**, not a claim to reproduce those exact diagrams.
- A new testbench is in [simulation/](../simulation/), but hardware validation and Quartus compilation remain outstanding.

No FPGA pin assignments or original Quartus project settings are included.
