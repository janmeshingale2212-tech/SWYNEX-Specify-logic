# Task 1: Specify logic

This is my first task for the VLSI internship. It is a small digital controller where the output is 1 only when reset is off and enable, input A and input B are all 1.

## Files
- truth-table.md: truth table and clock/reset notes
- data/: practice data, data dictionary and two bad inputs I used for testing (synthetic)
- rtl/: Verilog design
- tb/: testbench
- scripts/: Python check for missing or wrong values
- results/: logs and validation.csv

## Tools
Notepad++, EDA Playground (Icarus Verilog 12.0) and Python 3 for the input check.

## Steps
1. Went through the 16 rows of practice data. Only T08 gives output 1.
2. Made the truth table from it.
3. Used a Verilog design with a clocked output and a testbench that reads the data file.
4. Simulated it and checked the expected and observed outputs.

## Running on EDA Playground
1. Put rtl/controller.v in design.sv and tb/tb_controller.v in testbench.sv.
2. Add a file named practice-data.csv and paste in the data.
3. In the testbench, change "data/practice-data.csv" to "practice-data.csv".
4. Select Icarus Verilog 12.0 and click Run.

The
The log should end with Total=16 Errors=0.

## Input check
```
python3 scripts/check_inputs.py data/practice-data.csv
python3 scripts/check_inputs.py data/synthetic-missing.csv
python3 scripts/check_inputs.py data/synthetic-invalid.csv
```
The last two should say REJECTED.

## Assumptions
- One clock, output changes on the rising edge.
- Reset is synchronous, active high, and comes before enable.
- If enable is 0, the output is 0.
- Inputs are stable before the clock edge.
- The data does not mention clock or reset type, so I treated these as design choices.

## Limitations
- Only simulated, not tested on hardware.
- Setup and hold timing is not checked.
- The Python check has to be run separately
