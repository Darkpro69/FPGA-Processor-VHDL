# VHDL Source Files — COE328 Lab 6

This folder is ready for the **original VHDL source files from the final Quartus project**.

## Source modules to locate

Based on the Lab 6 report, the project uses the following functional blocks:

| Function | Module/source to locate |
| --- | --- |
| Register for operand A | Latch 1 |
| Register for operand B | Latch 2 |
| Processor controller | Finite-state machine (FSM) |
| Control word generation | Decoder |
| Initial instruction set | ALU_1 |
| Modified instruction set | ALU_2 |
| Conditional result indicator | ALU_3 |
| Display control | Seven-segment decoder(s) |

**Important:** This is a checklist, not a claim about the exact filenames. Keep the original `.vhd` filenames and module declarations from Quartus so project references remain consistent.

The full **final** code could not be reliably recovered from the lab report alone; no replacement or invented VHDL source has been added.

When uploading, include the finalized `.vhd` files from Quartus and any necessary `.bdf`, `.bsf`, `.qpf`, `.qsf`, and waveform/test files, keeping Quartus project relative paths consistent.

Avoid uploading generated database folders such as `db/` and `incremental_db/`. Review source for personal IDs and acknowledge partner contributions where applicable.
