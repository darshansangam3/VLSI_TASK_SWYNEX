# Task 02 – Write Verilog
## Digital Controller Design and Verification

### 1. Project Overview
This task involves implementing a small synthesizable digital controller using Verilog HDL. The design uses four 1-bit inputs: `reset`, `enable`, `input_a`, and `input_b`, and produces one output, `expected_output`.

### 2. Boolean Logic

The implemented Boolean expression is:

```verilog
assign expected_output = ~reset & enable & input_a & input_b;
```

The output becomes HIGH only when `reset = 0`, `enable = 1`, `input_a = 1`, and `input_b = 1`. For all other binary input combinations, the output remains LOW.

### 3. Design Assumptions
- Logic type: Combinational logic.
- Clock dependency: No clock required.
- All input signals are 1-bit wide.
- Enable is considered active HIGH.
- Output is determined by the implemented Boolean expression.

### 4. Input and Working Files
- `practice-data.csv` – Original supplied practice input.
- `data-dictionary.csv` – Definitions of input fields.
- `controller.v` – Synthesizable Verilog RTL.
- `controller_truth_table.xlsx` – Truth table.
- `design_assumptions.xlsx` – Documented design assumptions.
- `validation-results.csv` – Validation records.

### 5. Verification

Three validation scenarios were performed:

- **T01 – Normal input:** Verified all 16 binary input combinations. All results matched the expected Boolean logic.
- **T02 – Unknown input:** Tested Verilog four-state unknown-value propagation using `input_b = 1'bx`.
- **T03 – Constraint violation:** Tested testbench-side detection of an invalid 2-bit input value.

The corresponding testbenches are provided separately:
- `controller_tb_TO1.v`
- `controller_tb_TO2.v`
- `controller_tb_TO3.v`

### 6. Tools and Simulation Environment
- HDL: Verilog
- RTL simulation: Performed using an available licensed HDL simulation environment.
- Truth table and assumptions: Microsoft Excel.
- Validation records: CSV format.

### 7. Limitations
The T03 test demonstrates testbench-side constraint detection. It does not demonstrate rejection of the invalid value by the DUT because the RTL input port is only 1 bit wide.

The T02 test demonstrates simulation-level X propagation; it does not implement physical missing-input detection.

### 8. Evidence
Simulation screenshots for all three validation scenarios are available in the `Simulation_evidence/` folder.

### 9. Conclusion
The controller RTL was implemented and verified against all 16 binary input combinations. The validation scenarios demonstrate normal operation, unknown-value propagation, and testbench-side constraint checking.
