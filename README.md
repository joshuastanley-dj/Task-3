# SWYNEX VLSI Internship - Task 3: Simulate Testbench

## Overview
Full 16-case testbench simulation and waveform verification for the gated AND controller (`SWYNEX VLSI Internship - Task 3`).

## Repository Contents
* `design.v` - Synthesizable RTL design module (`gated_and_controller`).
* `testbench.v` - Exhaustive testbench simulating all 16 `practice-data.csv` vectors (`T01`–`T16`), missing-input (`X`) propagation, and VCD waveform dump.
* `validation-template.csv` - Validation log comparing expected vs. observed outputs.
* Simulation log screenshot from EDA Playground (Icarus Verilog 12.0).

## Results
All 16 truth-table combinations (`T01`–`T16`) and edge cases passed with 100% match between expected and observed outputs.
