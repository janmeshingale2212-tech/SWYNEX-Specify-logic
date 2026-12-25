Task 1: Specify logic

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
```
python3 scripts/check_inputs.py data/practice-data.csv
python3 scripts/check_inputs.py data/synthetic-missing.csv
python3 scripts/check_inputs.py data/synthetic-invalid.csv
iverilog -o sim rtl/controller.v tb/tb_controller.v
vvp sim
```
The two synthetic files should print REJECTED. This is the expected result.

## Assumptions
- One clock; the output changes on the rising edge.
- Reset is synchronous, active high, and overrides enable.
- When enable is 0, the output becomes 0.
- Inputs are stable before the rising edge.
- Clock and reset behaviour are not given in the practice data, so these are design choices.

## Limitations
- Simulation only, not tested on hardware.
- Setup and hold timing is not tested.
- The input check is a separate step, run before simulation.
````
