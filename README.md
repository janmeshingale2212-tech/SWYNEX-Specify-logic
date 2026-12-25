# SWYNEX-Specify-logic
SWYNEX VLSI Internship – Task 01: Specify Logic. Digital controller truth table, clock and reset assumptions, and validation results.
 Task 01 – Specify Logic

## Objective
Define and validate the input-output behavior of a simulated digital controller using the supplied synthetic practice data.
Logic specification for a small simulated digital controller.

## Files
- truth-table.md: truth table and clock/reset assumptions (main output)
- data/: practice data and dictionary (unchanged) and two synthetic bad inputs
- rtl/, tb/: Verilog design and testbench
- scripts/check_inputs.py: rejects missing or non-binary values
- results/: logs and validation.csv

## Tools
Icarus Verilog and Python 3

## Workflow (input to output)
1. Read the 16 rows of practice data. Only T08 gives output 1.
2. Wrote the rule and truth table from that.
3. Implemented it in Verilog with a registered output.
4. Checked the input files, then simulated all 16 rows.

## How to run (from this folder)
    python3 scripts/check_inputs.py data/practice-data.csv
    iverilog -o sim rtl/controller.v tb/tb_controller.v
    vvp sim

## Limitations
- Simulation only, not tested on hardware.
- Setup and hold timing is not tested.
- The input check is a separate step, run before simulation.

