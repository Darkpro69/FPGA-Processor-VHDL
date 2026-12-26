# FPGA Processor in VHDL — COE328 Lab 6

An educational **8-bit processor design** developed for a digital systems laboratory using **VHDL** and **Intel Quartus**. The design combines operand registers, a control finite-state machine (FSM), a decoder, arithmetic/logic units (ALUs), and seven-segment output logic.

## Architecture

```text
A[7:0] ──> Input register ──┐
                             ├──> ALU ──> Result / sign ──> 7-segment display
B[7:0] ──> Input register ──┘        ^
                                    |
Clock / Reset ──> FSM ──> Decoder ───┘
                       (operation select)
```

## Lab 6 features

- **Two 8-bit registers:** store input operands with clock and reset control.
- **Finite-state machine:** sequences the processor's control states.
- **Decoder:** translates control state into the operation-selection signal.
- **ALU_1:** arithmetic and bitwise operations.
- **ALU_2:** modified operations such as bit manipulation, comparisons, and rotations.
- **ALU_3:** extended control/output behaviour, including an even/odd digit indication.
- **Seven-segment display logic:** converts processor results for the FPGA board's display.

## Project files

- [VHDL source folder](vhdl/) — intended for the **original final** `.vhd` files used in Quartus.
- [Images folder](images/) — for screenshots of block diagrams, simulation waveforms, and FPGA results.

**Source status:** The original final Quartus VHDL files are not uploaded here yet. This repository documents the design, but the report alone is not a substitute for the source code.

## Tools

- VHDL
- Intel Quartus / Quartus II
- Functional waveform simulation
- Altera DE2 FPGA development board (project hardware target)

## Verification

The laboratory report describes functional simulations for the processor design and FPGA-board testing. The source files, testbench or waveform files, and reproducible compile instructions will be added when the final project folder is available.

## Portfolio note

This was a **course laboratory project**, not an independent commercial CPU implementation. Documentation and source should distinguish individual contributions from collaborative coursework. Student IDs and other personal identifiers should be removed before publishing full reports or code comments.
