# Truth table

out = (NOT reset) AND enable AND input_a AND input_b

X means don't care.

| reset | enable | input_a | input_b | out (after rising edge) |
|---|---|---|---|---|
| 1 | X | X | X | 0 |
| 0 | 0 | X | X | 0 |
| 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 | 1 |

All 16 combinations are listed in data/practice-data.csv.

## Clock and reset assumptions
- One clock. The output changes only on the rising edge.
- Reset is synchronous, active high, and has priority over enable.
- When enable is 0 the output becomes 0 (it does not hold the old value).
- Inputs are stable before the rising edge.

The practice data does not specify clock or reset behaviour, so these are design choices.
