# Task 03 – Simulate Testbench

## Objective
To simulate the Verilog controller using testbenches and validate its output for normal inputs, unknown inputs, and constraint-violating inputs.

## Design Under Test
- Module: `controller`
- Design type: Combinational logic
- Inputs: `reset`, `enable`, `input_a`, `input_b`
- Output: `expected_output`

## Test Cases

### T01 – Normal Input Combinations
- Tested all 16 binary input combinations.
- Verified the DUT output against the expected results.
- Result: 16 PASS, 0 FAIL.

### T02 – Unknown Input
- Applied `1'bx` to `input_b`.
- Verified that the unknown value propagated to the output.
- Result: PASS using Icarus Verilog.

### T03 – Width Violation
- Applied `2'b10` to the 1-bit `input_a` DUT port.
- Testbench detected the invalid-width stimulus.
- Simulator reported a port-width warning and truncated the extra bit.
- Result: PASS for testbench-side validation.

## Simulation Results

| Test | Simulator | Result |
|---|---|---|
| T01 | Icarus Verilog | PASS |
| T02 | Icarus Verilog | PASS |
| T03 | Icarus Verilog | PASS |

## Files
The folder contains the RTL source, testbenches, input data, validation results, and simulation evidence.

## Conclusion
The controller was simulated and validated for normal binary input combinations, unknown-state propagation, and width-violation stimulus. All three test cases passed their respective checks.

