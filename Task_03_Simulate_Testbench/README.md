# Task 03 – Simulate Testbench

## Objective

To simulate the Verilog controller using testbenches and validate its output for normal inputs, unknown inputs, and constraint-violating inputs.

## Design Under Test

- Module: `controller`
- Design type: Combinational logic
- Inputs: `reset`, `enable`, `input_a`, `input_b`
- Output: `expected_output`

## Assumptions

- `reset` is active HIGH.
- `enable` is active HIGH.
- The controller uses combinational logic; no clock is required.
- All DUT input ports are 1-bit signals.
- The output is HIGH only when `reset=0`, `enable=1`, `input_a=1`, and `input_b=1`.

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

## Simulation Setup

- Platform: EDA Playground
- Simulator: Icarus Verilog
- RTL source: `controller`
- Testbenches: T01, T02, and T03.
- Each testbench was selected and executed using the **Run** button in EDA Playground.
- Simulation output was checked in the console.

## Limitations

- T02 verifies unknown-state propagation in a four-state simulator.
- Verilator's default two-state behavior may not preserve `X` values in the same way.
- T03 detects invalid-width stimulus in the testbench. The DUT itself does not reject the invalid width; the simulator truncates the extra bit.

## Files

The folder contains the RTL source, testbenches, input data, validation results, and simulation evidence.

## Conclusion

The controller was simulated and validated for normal binary input combinations, unknown-state propagation, and width-violation stimulus. All three test cases passed their respective checks.
