# 8-Bit FPGA Processor in VHDL
### COE328 Digital Systems — General-Purpose Processor Design

**Technologies:** VHDL · Intel/Altera Quartus II · Digital Logic · FPGA · Functional Simulation · Seven-Segment Displays

## 1. Project overview

In this digital systems laboratory, I studied the design and operation of a simplified **8-bit general-purpose processor** using VHDL and Quartus. The objective was to build a system from smaller digital components and understand how they communicate to perform different arithmetic and logic operations.

The processor uses **two input registers, a finite state machine (FSM), a 4-to-16 instruction decoder, an arithmetic logic unit (ALU), and seven-segment display logic**. The registers store two 8-bit operands, the FSM determines which operation should execute, and the decoder converts that control state into a one-hot instruction word. The ALU then processes the operands, and the display circuit presents the result.

I explored three variations: an initial ALU with arithmetic and logic operations; a modified ALU with bit manipulation and comparison functions; and an extension that detects whether a four-bit control digit is even or odd.

This repository is a **course-based FPGA design project**. It contains **recovered authentic Quartus project files** in [`original-quartus/`](original-quartus/) as well as a separate, **later VHDL reconstruction** in [`vhdl/`](vhdl/) for concepts not fully represented by the recovered files. The uploaded Quartus ZIP did not include two externally referenced VHDL dependencies or the final separate ALU_2 and ALU_3 project files. **The original Lab 6 design compiled successfully in Quartus, was demonstrated on the FPGA board, and earned a 100% grade.** The separately reconstructed VHDL examples in this repository have not been retested as a complete replacement project.

## 2. Processor architecture

```text
   A[7:0] ──► Register A ──┐
                           │
                           ├──► ALU ──► Result [7:0] ──► Seven-segment display
                           │               │
   B[7:0] ──► Register B ──┘               └──► Sign output (Neg)

   Clock / Reset ──► FSM (S0–S8) ──► 4-to-16 decoder ──► ALU operation select
                         │
                         └──► 4-bit digit ──► Even/odd logic ──► y/n display
```

The main idea is to separate the design into a **datapath** and a **control path**:

- **Datapath:** The two registers hold the operands, and the ALU performs the selected calculation.
- **Control path:** The FSM and decoder decide which calculation the ALU performs at a given state.
- **Output path:** The result is converted into signals suitable for active-low seven-segment displays on an FPGA development board.

**Figure 1 — Complete processor block diagram:** *Screenshot to be added.*

## 3. Building the individual components

### 3.1 Latch 1 — Register for input A

The first module stores an 8-bit input operand `A`. Although named “Latch 1” in the lab, its behavior is that of an **edge-triggered register**: the value updates only on a rising clock edge.

The `Resetn` input is **active-low**. Whenever `Resetn = 0`, the register clears to zero. Otherwise, it captures the input on the next rising edge and holds that value between clock edges. This matters because the ALU requires stable operands while the processor's instruction selection changes.

| Resetn | Clock event | Stored output |
| --- | --- | --- |
| 0 | Any | `00000000` (clear) |
| 1 | Rising edge | Capture `A[7:0]` |
| 1 | No rising edge | Hold previous value |

**Figure 2 — Register A symbol and timing waveform:** *Screenshot to be added.*

### 3.2 Latch 2 — Register for input B

The second module uses the same clock and reset behavior to store operand `B[7:0]`. Having separate input registers makes it possible to keep two operands available to the ALU without relying on continuous changes at the external switches.

**Figure 3 — Register B symbol and timing waveform:** *Screenshot to be added.*

### 3.3 The 4-to-16 decoder

The decoder converts a **4-bit control input into a 16-bit one-hot output**. “One-hot” means only one bit is asserted at a time. Each active bit represents a different ALU operation.

The implementation described in the lab is made from **two 3-to-8 decoder blocks**. The most significant selection bit enables either the lower group or the upper group of eight output lines, while the remaining three bits determine the selected output within that group.

For example, the microcode order used by the ALU is:

| Control input | Active microcode |
| --- | --- |
| `0000` | `8000` |
| `0001` | `4000` |
| `0010` | `2000` |
| `0011` | `1000` |
| ... | ... |
| `1000` | `0080` |

These values are **hexadecimal operation masks**, not student-number digits. Using a single asserted operation bit makes the ALU control logic easy to interpret.

One challenge during this lab was matching the displayed decoder bit order to the bit order expected by the ALU. A reversed bus can make the correct control state appear to select the wrong instruction, even though the underlying logic is behaving consistently.

**Figure 4 — Decoder implementation and one-hot output waveform:** *Screenshot to be added.*

### 3.4 Finite state machine — The control unit

The FSM is the processor's **sequencer**. It advances through **nine states, S0 to S8**, and then returns to S0. Each state generates a four-bit `current_state` output that feeds the instruction decoder.

The laboratory controller also outputs a separate four-bit digit used in the final conditional-display experiment. The actual student-specific digit sequence is intentionally omitted from this public explanation.

A reset initializes the controller to S0. After each applicable clock transition, the state advances. This creates an automatic instruction sequence instead of requiring the user to manually select each operation.

The distinction between the two FSM outputs is important:

- `current_state` indicates **which instruction** the decoder should select.
- The additional digit output provides **data for the even/odd detection circuit**.

**Figure 5 — FSM state diagram and state-transition waveform:** *Screenshot to be added.*

## 4. ALU_1 — Initial processor design

For the first processor variation, I combined the registers, FSM, decoder, ALU, and display logic into one system. The ALU accepts two 8-bit operands and a 16-bit control word, then produces an 8-bit output.

The output is split into two four-bit groups so it can be shown as two hexadecimal digits:

```text
Result[7:0] = R2[3:0] & R1[3:0]
               high       low
```

An additional `Neg` signal indicates a negative result for relevant subtraction cases.

### Original instruction set

| State | OP (hex) | ALU operation |
| --- | --- | --- |
| S0 | `8000` | `A + B` |
| S1 | `4000` | `A - B` |
| S2 | `2000` | `NOT A` |
| S3 | `1000` | `A NAND B` |
| S4 | `0800` | `A NOR B` |
| S5 | `0400` | `A AND B` |
| S6 | `0200` | `A XOR B` |
| S7 | `0100` | `A OR B` |
| S8 | `0080` | `A XNOR B` |

**Example using generic operands (not the lab's student-specific values):** if `A = 0x3C` and `B = 0x0F`, then `A + B = 0x4B`. The ALU would output `R2 = 0100` and `R1 = 1011`, which represent the two hexadecimal result digits.

The purpose of the functional simulation was to observe the state change, selected instruction, and corresponding output on successive clock cycles.

**Figure 6 — Integrated ALU_1 block schematic:** *Screenshot to be added.*

**Figure 7 — ALU_1 operation-selection and output waveform:** *Screenshot to be added.*

## 5. ALU_2 — Modified instruction set

The second processor variation keeps the same surrounding architecture—registers, FSM, decoder, and displays—but changes the functions performed inside the ALU. This illustrates why modular hardware design is useful: a single processing component can be modified while retaining the overall control system.

In addition to basic logical operations, this version includes **nibble swapping, bit-order reversal, magnitude comparison, and bit rotation**.

| State | OP (hex) | Modified operation |
| --- | --- | --- |
| S0 | `8000` | Swap upper and lower four-bit nibbles of A |
| S1 | `4000` | `A OR B` |
| S2 | `2000` | `B - 5` |
| S3 | `1000` | `NOT A` |
| S4 | `0800` | Reverse the order of all eight bits of A |
| S5 | `0400` | Return the larger of A and B |
| S6 | `0200` | `A - B` |
| S7 | `0100` | `A XNOR B` |
| S8 | `0080` | Rotate B left by three bit positions |

For example, with `A = 0011 1100`, swapping the nibbles produces `1100 0011`. Unlike a logical shift, a **rotation** wraps bits around instead of discarding them.

I used the expected outputs from the instruction table to reason about the simulation waveform and confirm which operation corresponded to each microcode.

**Figure 8 — Modified ALU_2 processor schematic:** *Screenshot to be added.*

**Figure 9 — ALU_2 waveform showing instruction changes and results:** *Screenshot to be added.*

## 6. ALU_3 — Even/odd detection and display control

The third variation retains the original ALU instruction set and adds a new output function: determining whether the current four-bit digit supplied by the control unit is **even or odd**.

A binary integer is even when its **least significant bit (LSB) is 0**. It is odd when that bit is 1. Therefore, it is not necessary to compare the entire number or perform division.

The conditional logic can be expressed as:

```text
if digit(0) = '0' then
    display "y"    -- even
else
    display "n"    -- odd
end if
```

| Least-significant bit | Interpretation | Display |
| --- | --- | --- |
| 0 | Even | `y` |
| 1 | Odd | `n` |

A separate seven-segment decoding stage converts the logical result into the physical segment pattern. This keeps the parity decision independent of the arithmetic output produced by the ALU.

**Figure 10 — ALU_3 control and parity-detection connections:** *Screenshot to be added.*

**Figure 11 — Even/odd waveform and seven-segment y/n display:** *Screenshot to be added.*

## 7. Seven-segment displays

The processor output is represented in binary, but users need a readable display. Seven-segment logic converts a four-bit value into signals for seven LED segments.

On the Altera DE2 board, the HEX displays are **active-low**: driving a segment line low turns that segment on. The result's lower and upper four-bit values can therefore be displayed as separate hexadecimal digits. The conditional output in ALU_3 uses custom patterns for `y` and `n`.

Separating the display logic from the ALU made the system easier to modify without changing the arithmetic core.

## 8. Simulation, verification, and hardware

The completed lab was compiled successfully in Quartus, verified through functional simulation and demonstrated on the Altera DE2 FPGA board. The work received **100%**. The verification workflow involved:

1. Testing register reset and rising-edge capture.
2. Checking the decoder's one-hot control output for different selections.
3. Observing the FSM move through its control states.
4. Calculating expected ALU results before comparing them with waveforms.
5. Checking the modified ALU and even/odd display behavior.
6. Connecting the design to the FPGA development board and examining the outputs.

### What the available files demonstrate

The original report contains historical screenshots and descriptions. The recovered ZIP contributes **authentic Quartus II source artifacts** (VHDL, block diagrams, symbol definitions, project settings, and waveforms), available in [`original-quartus/`](original-quartus/). Its project file selects `ALU_1` as the top-level entity, but the original `.qsf` references `fsm.vhd` and `decode.vhd` outside the ZIP. The separate `vhdl/` directory contains **later reconstructed examples**, including a unified `FPGA_Processor.vhd` top-level design. These reconstructed interfaces are not guaranteed to match the original Quartus project.

**Verification distinction:** The **original lab design was compiled and tested successfully**. The separately reconstructed `vhdl/` examples are not identical to the original submission and have not been independently recompiled or retested here.

## 9. Challenges and lessons learned

**Control-signal ordering:** One of the most important challenges was interpreting the decoder and ALU bus ordering. Matching one-hot microcode positions to the correct instruction helped me understand how multiple digital modules communicate.

**Timing and reset behavior:** Working with rising-edge storage elements and reset signals reinforced the distinction between combinational logic and sequential logic. The registers store operands, while the FSM advances the instruction sequence over time.

**Modular design:** Replacing ALU functions without redesigning the complete control path showed the practical value of separating the datapath, instruction decoder, and output logic.

**Verifying expected results:** Comparing hand-calculated binary or hexadecimal outputs with simulation waveforms helped connect theoretical logic operations to the behavior of a digital system.

## 10. Repository structure

| Path | Purpose |
| --- | --- |
| [`original-quartus/`](original-quartus/) | Recovered original Quartus II VHDL, project settings, block diagrams, symbols and waveform archives | 
| [`vhdl/`](vhdl/) | Reconstructed VHDL: registers, FSM, decoders, three ALU versions, displays, top level |
| [`images/`](images/) | Placeholder for original Quartus block-diagram and waveform screenshots |
| [Original Lab 6 report](General%20Processing%20Unit%20FGPA%20Lab%20Report.pdf) | Historical course report |

## 11. Project status

**Completed course lab:** Successful Quartus compilation, simulation, FPGA-board demonstration and **100% lab grade**.

**GitHub files:** Authentic files from the successful lab are available in `original-quartus/` alongside separately reconstructed educational VHDL in `vhdl/`. **The lab itself worked**. To recompile *using only the uploaded ZIP*, a visitor would still need two externally referenced source files and the separate final ALU_2/ALU_3 files; these were not included in the uploaded archive. This is an archive-completeness limitation, **not a failure of the original design**.

**Next documentation step:** Add my original Quartus screenshots to `images/` and embed them alongside the relevant explanations above.

*This was a collaborative educational lab. The original files and later reconstructed examples are presented separately and attributed accurately; the available archive is a partial recovery of the original Quartus project, not a complete repeatable submission.*
