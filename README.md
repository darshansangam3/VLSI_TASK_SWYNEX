# VLSI Task 01 – Digital Controller

## 1. Project Overview

This project implements and verifies a simple combinational digital controller using Verilog HDL.

The controller has four 1-bit inputs:

- `reset`
- `enable`
- `input_a`
- `input_b`

It produces one output, `expected_output`, based on the input conditions.

## 2. Boolean Logic

The implemented Boolean expression is:

\[
Y = \overline{reset} \land enable \land input_a \land input_b
\]

The output is `1` only when:

- `reset = 0`
- `enable = 1`
- `input_a = 1`
- `input_b = 1`

For all other binary input combinations, the output is `0`.

## 3. Design Assumptions

| Item              | Assumption |
|-------------------|------------|
| Logic type        | Combinational |
| Clock             | Not required; the output depends directly on the current inputs |
| Reset behavior    | `reset = 0` permits normal output generation; `reset = 1` forces the output low |
| Enable behavior   | `enable = 1` is required for the output to become high |
| Input values      | Each functional input is intended to be binary (`0` or `1`) |
| Output            | One-bit logic output |

The reset behavior above is interpreted from the supplied input/output truth-table data. No sequential reset or clocked behavior is implemented.

## 4. Project Files

- `controller.v` – Verilog RTL design.
- `controller_tb_TO1.v` – Testbench for T01 (normal operation).
- `controller_tb_TO2.v` – Testbench for T02 (unknown input).
- `controller_tb_TO3.v` – Testbench for T03 (constraint violation).
- `controller_truth_table.xlsx` – Truth table and design assumptions.
- `validation_results.csv` – Validation results and evidence.
- `README.md` – Project documentation.
- `Simulation_Evidence/` – Simulation screenshots and logs.
Keep the original assignment input files unchanged. Store working copies and generated outputs separately.

## 5. Tools Used

- Verilog HDL
- EDA Playground – online environment for compiling and simulating the Verilog RTL and testbench
- Spreadsheet editor – for preparing the truth table and validation records

## 6. Simulating on EDA Playground

1. Open [EDA Playground](https://www.edaplayground.com/).
2. Select **Verilog** as the language.
3. Paste the contents of `controller.v` into the **Design** pane.
4. Paste the contents of `controller_tb.v` into the **Testbench** pane.
5. Select an available Verilog simulator from the simulator list.
6. Enable any required run or console options shown by the site.
7. Click **Run** and inspect the transcript/output pane.

The normal-operation testbench iterates through all 16 combinations of the four 1-bit inputs. It prints a PASS or FAIL result for each combination.

For the implemented logic, the only combination expected to produce `expected_output = 1` is:

```text
reset=0, enable=1, input_a=1, input_b=1
```

All other binary combinations are expected to produce `0`.

Save a screenshot or copy the transcript showing the complete run as evidence. The exact simulator options available on EDA Playground may vary.

## 7. Validation Summary

### T01 – Normal input

- Stimulus: `reset=0`, `enable=1`, `input_a=1`, `input_b=1`
- Expected output: `1`
- Observed output: `1`
- Result: PASS

The full truth-table simulation checked all 16 binary input combinations.

### T02 – Unknown input value

- Stimulus: `reset=0`, `enable=1`, `input_a=1`, `input_b=x`
- Expected simulation result: `x`
- Observed simulation result: `x`
- Result: PASS

This test demonstrates Verilog four-state unknown-value propagation. It does not demonstrate detection or rejection of a physically missing input.

### T03 – Constraint violation

- Stimulus presented in the testbench: `input_a=2'b10`
- Intended input constraint: `input_a` must be `0` or `1`
- Observed testbench result: the testbench-side check detects the value as invalid
- Result: PASS for testbench constraint detection

**Limitation:** The RTL port `input_a` is 1 bit wide. Connecting a 2-bit testbench value to it causes a port-width mismatch and truncation. Therefore, this test demonstrates that the testbench detects the invalid stimulus; it does not demonstrate that the controller RTL rejects the invalid value. Do not describe this as a successful DUT rejection.

## 8. Limitations

- The controller is combinational and has no clocked or sequential behavior.
- The design uses 1-bit input ports, so values outside `0` and `1` cannot be represented at the RTL port.
- Unknown (`x`) simulation values are used to study four-state logic behavior; they are not a physical input value.
- T03 performs constraint checking in the testbench, not inside the DUT.
- No timing, power, or physical implementation analysis is included.

## 9. Reproducibility and Evidence

To reproduce the simulation:

1. Open EDA Playground.
2. Paste the RTL and testbench into their respective panes.
3. Select Verilog and an available simulator.
4. Run the testbench.
5. Confirm that all 16 binary combinations print PASS for the normal-operation test.
6. Save the complete transcript or screenshots as simulation evidence.
7. Keep the truth table and validation CSV with the project.

Only use files and simulation evidence that you are authorized to share. Do not include private institute/company server paths, credentials, or internal environment details in the external submission.
