# 8-Bit FPGA Processor in VHDL — COE328 Lab 6

A **reconstructed implementation** of the simple general-purpose processor described in my COE328 Digital Systems Lab 6 report. The processor has operand registers, a nine-state finite-state machine (FSM), a one-hot instruction decoder, three ALU variations, and seven-segment output logic.

> **Important source provenance:** I no longer have the original final Quartus project files. The VHDL in this repository was **recreated from my lab report and earlier design discussions**. It follows the documented functions and expected results, but it is **not the original submitted source** and has not yet been compiled or verified on my FPGA board.

## Architecture

```text
     A[7:0] --> Latch1 --+
                         |
                         +--> ALU_1 / ALU_2 / ALU_3 --> R2:R1 --> HEX1:HEX0
                         |
     B[7:0] --> Latch2 --+

     Clock / Resetn --> FSM (S0 ... S8) --> 4-to-16 decoder --> OP
                           |
                      student digit --------> even/odd 'y' or 'n'
                           |
                      HEX2:HEX3 (digit/state)
```

- **Input registers:** 8-bit, rising-edge capture, asynchronous active-low reset.
- **FSM:** S0 through S8, wraps back to S0. Digits: 5, 0, 1, 3, 6, 0, 1, 3, 4.
- **Decoder:** 4-to-16 one-hot, built from two 3-to-8 decoders; S0 selects `8000`, S8 selects `0080`.
- **ALU_1:** original nine arithmetic/logic instructions.
- **ALU_2:** modified nine-operation instruction set.
- **ALU_3:** original ALU_1 instructions plus even/odd indication.
- **Seven-segment:** active-low patterns suitable for DE2-style HEX displays.

## Instruction sets

| FSM state | OP (hex) | ALU_1 | ALU_2 |
| --- | --- | --- | --- |
| S0 | `8000` | A + B | Swap nibbles of A |
| S1 | `4000` | A − B | A OR B |
| S2 | `2000` | NOT A | B − 5 |
| S3 | `1000` | A NAND B | NOT A |
| S4 | `0800` | A NOR B | Reverse the bit order of A |
| S5 | `0400` | A AND B | MAX(A, B) |
| S6 | `0200` | A XOR B | A − B |
| S7 | `0100` | A OR B | A XNOR B |
| S8 | `0080` | A XNOR B | Rotate B left by 3 bits |

The lab report's example inputs were **A = 0x17** and **B = 0x06**. Corresponding expected results are included in the [testbench](simulation/tb_processor.vhd).

## Repository contents

- [VHDL source files](vhdl/) — register, FSM, decoder, ALU, display, and integrated top-level code.
- [Simulation testbench](simulation/tb_processor.vhd) — new self-checking assertions based on the reported expected outputs.
- [Images](images/) — a folder ready for actual Quartus screenshots, block diagrams, and waveform images.
- **Lab report PDF** — original course document, for background. The report may contain identifying details; review before sharing it publicly.

## Build and simulation

The following example uses **GHDL** from the repository root. In Quartus, add the VHDL files to a project in the same dependency order and use `FPGA_Processor` as the top-level entity.

```bash
ghdl -a --std=08 vhdl/Latch1.vhd vhdl/Latch2.vhd vhdl/FSM.vhd \
  vhdl/decod3x8.vhd vhdl/decod4x16.vhd \
  vhdl/ALU_1.vhd vhdl/ALU_2.vhd vhdl/ALU_3.vhd \
  vhdl/sseg_hex.vhd vhdl/sseg_yesno.vhd vhdl/FPGA_Processor.vhd \
  simulation/tb_processor.vhd

ghdl -e --std=08 tb_processor
ghdl -r --std=08 tb_processor --stop-time=150ns
```

The testbench checks all nine operation states for both ALU instruction sets, the FSM digit sequence, and the ALU_3 parity indicator. **These checks are supplied but have not yet been run in Quartus or on the real DE2 hardware.**

## FPGA hardware considerations

The reconstructed top-level exposes inputs `A`, `B`, `Clock`, `Resetn`, `data_in`, `ALU_Mode`, and the active-low `HEX0..HEX5` outputs. Actual DE2 board deployment additionally requires device selection, correct I/O pin constraints, clock and key polarity checks, and a new Quartus `.qsf`. The original board pin settings and BDF diagrams are not available in this reconstruction.

## Lessons learned

I learned to reason about FSM sequencing, one-hot microcode, ALU operations, registered datapaths, and display interfaces; the reconstructed repository makes that architecture inspectable in source code.

**Scope:** Educational course-related reconstruction; not a claim of an independently fabricated CPU or of fresh hardware verification. Credit should be given for any contributions from the original lab team.
