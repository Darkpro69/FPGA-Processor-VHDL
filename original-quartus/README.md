# Original COE328 Lab 6 Quartus Project Files

This folder contains files recovered from the uploaded **COE328 Lab 6 project ZIP** (November 2026). These are separate from the **reconstructed** VHDL examples in [`../vhdl/`](../vhdl/).

## Directly viewable source files

- [`ALU.vhd`](ALU.vhd) — the original ALU core from the ZIP, including nine operation cases
- [`latch1.vhd`](latch1.vhd) — operand A register
- [`latch2.vhd`](latch2.vhd) — operand B register
- [`sseglab6.vhd`](sseglab6.vhd) — active-low hexadecimal and sign display encoding
- [`Lab6.qpf`](Lab6.qpf) — the original Quartus project file
- [`Lab6.qsf`](Lab6.qsf) — Quartus device, top-level and source assignments (one absolute computer path removed)

These original VHDL and `.qpf` files were preserved byte-for-byte. The `.qsf` is minimally edited to remove a machine-specific absolute path.

## Downloadable original diagrams and waveforms

- [**Quartus project source archive**](Quartus_Project_Source.tar.xz) — 16 files total, including the original `.bdf` block diagrams, `.bsf` symbols, `.qpf`/`.qsf` and VHDL files.
- [**Quartus waveform archive**](Quartus_Waveform_Files.tar.xz) — 8 original `.vwf` waveform files documenting the registers, FSM, decoder and ALU_1 simulation setup.

The archives are `.tar.xz` files. On Windows 11, you can extract them with a compatible archive application, or in PowerShell:

```powershell
tar -xf Quartus_Project_Source.tar.xz
tar -xf Quartus_Waveform_Files.tar.xz
```

Place the extracted files in the **same Quartus project directory** to preserve the block-diagram symbol dependencies.

## Important limitations

**The original Lab 6 project compiled and operated successfully in Quartus, was demonstrated on the Altera DE2 FPGA board, and received a 100% lab grade.** The ZIP recovered for GitHub is not a fully self-contained copy of that successful project, because:

1. The original `Lab6.qsf` refers to two VHDL source files located outside the ZIP: `../COE328LAB5/fsm.vhd` and `../Downloads/COE328LAB4/decode/decode.vhd`. They need to be recovered or recreated, and the paths updated, for a repeatable build.
2. The project's selected top-level entity is **`ALU_1`**. The uploaded ZIP does **not** contain the final separate `ALU_2` or `ALU_3` Quartus projects or their actual source files.
3. Compiled `db/`, `incremental_db/`, `output_files/` files, `.sof`, `.pof`, backup and lock files were deliberately omitted to keep this portfolio repository lightweight.
4. The original lab was compiled and demonstrated successfully. No new compile has been performed directly from this GitHub archive; this does not change the confirmed outcome of the course lab.

Do not combine the reconstructed `vhdl/` files with this original Quartus project and assume they are pin-for-pin or cycle-for-cycle equivalent. The control interfaces differ, including how the ALU interprets the 16-bit operation bus.
