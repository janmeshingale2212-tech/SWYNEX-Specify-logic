# SWYNEX-Specify-logic
SWYNEX VLSI Internship – Task 01: Specify Logic. Digital controller truth table, clock and reset assumptions, and validation results.
 Task 01 – Specify Logic

## Objective
Define and validate the input-output behavior of a simulated digital controller using the supplied synthetic practice data.

## Inputs and outputs
The input file contains 16 records with a case identifier, reset, enable, input A, input B and expected output. Case identifiers are preserved as text.
The four input signals are treated as binary values.
## Input Data 
The data dictionary identifies the following six fields:
Field	           Meaning
case_id	           Synthetic test record identifier
reset	           Reset input
enable	           Enable input
input_a	           First binary input
input_b	           Second binary input
expected_output	   Required controller output

## Logic
The output is 1 only when reset is 0 and enable, A and B are all 1. 
The Boolean expression is:
`Y = NOT(reset) AND enable AND A AND B`
## Truth table
Based on practice-data.csv, the complete truth table is:

Case	Reset	Enable	A	B	Output
T01        	0	0	    0	0	0
T02	        0	0	    0	1	0
T03	        0	0	    1	0	0
T04        	0	0	    1	1	0
T05	        0	1	    0	0	0
T06      	  0	1	    0	1	0
T07     	   0	1	    1	0	0
T08	        0	1	    1	1	1
T09	        1	0	    0	0	0
T10	        1	0	    0	1	0
T11        	1	0	    1	0	0
T12      	  1	0	    1	1	0
T13	        1	1	    0	0	0
T14       	 1	1	    0	1	0
T15	        1	1	    1	0	0
T16	        1	1	    1	1	0
## Boolean expression
The output is HIGH only when reset is LOW, enable is HIGH, and both inputs are HIGH.
Y=(notReset).Enable.A.B
This gives the following behaviour:
Reset = 1: Output is 0.
Enable = 0: Output is 0.
Reset = 0, Enable = 1, A = 1, B = 1: Output is 1.
All other combinations produce 0.
Combinational logic: Output responds to the current inputs; no clock or stored state is required.
Active-high reset: reset = 1 forces the output to 0.
Active-high enable: enable = 1 permits the output to become 1 when both inputs are 1 and reset is 0.
Valid inputs: Each signal must be present and have a binary value of 0 or 1.
## Clock and reset assumptions
The supplied data does not specify clock timing. This implementation is treated as combinational logic with active-high reset and enable. Reset forces the output to 0.
No clock edge or stored state is modeled.
Test	Input	                                                 Expected	Observed	   Status
T01 – Normal input	reset=0, enable=1, A=1, B=1  	               1	           1	  Pass
T02 – Missing input	reset=0, enable=1, A=1, B=blank    	   Reject missing field	 Not run	 Pending
T03 – Constraint violation	reset=0, enable=1, A=2, B=1	  Reject nonbinary value 	Not run	 Pending
## Tools and procedure
Python was used to read the practice CSV, evaluate the expression for each record and compare the calculated output with the supplied expected output. 
The original input file should be retained unchanged. The truth table and validation results should be saved separately.

## Results and limitations
The expression matched all 16 supplied records. Missing-input and nonbinary-input rejection checks remain to be executed. No RTL simulation or timing analysis has been performed.
 The signal meanings and timing assumptions are limited to what the supplied files establish or explicitly state as assumptions.
