# SWYNEX VLSI Design Internship — Task 1: Specify Logic

## Project
Simulated digital controller. The supplied practice data is fictional/synthetic and is not a real client engagement.

## Files
- `original_practice_data.csv` — unchanged copy of the supplied practice data.
- `working_output_all_16_cases.csv` — working copy with a calculated `observed_output` and comparison column.
- `truth_table.csv` — complete 16-row truth table.
- `validation-results.csv` — three validation cases, including normal, missing-input, and invalid-domain cases.
- `digital_controller.v` — synthesizable Verilog RTL for the assumed synchronous controller.
- `digital_controller_tb.v` — simple Verilog testbench.
- `task1-report.pdf` — report containing logic, assumptions, results, and limitations.

## Logic derived from the supplied 16 records
The expected output is 1 only for reset=0, enable=1, input_a=1, input_b=1.
Boolean equation: `Y = ~reset & enable & input_a & input_b`.

## Clock/reset assumptions
1. The controller uses a rising-edge-triggered clock.
2. Reset is active-high and synchronous to the rising clock edge.
3. On a rising edge with reset=1, output is set to 0.
4. Otherwise, output is set to `enable & input_a & input_b`. Thus enable=0 forces output low.
5. Clock frequency and reset pulse duration are not specified by the supplied dataset; no numeric frequency is assumed.

## Input constraints and missing values
- `reset`, `enable`, `input_a`, and `input_b` must each be binary (0 or 1).
- A missing field or a value outside {0,1} is invalid and must be rejected before the RTL input stage. The RTL itself assumes validated 1-bit signals.
- Two extra validation examples (missing input and value 2) are explicitly synthetic, as permitted by the task brief.

## Validation method and evidence
- All 16 supplied rows were evaluated using the Boolean equation and compared with `expected_output`. Results are in `working_output_all_16_cases.csv`.
- The three entries in `validation-results.csv` are reference-model/input-validation checks. They are not represented as a completed simulator run.
- To obtain HDL simulator evidence, run `digital_controller.v` and `digital_controller_tb.v` in EDA Playground (Icarus Verilog) or another Verilog simulator, then save a screenshot or transcript of the console output.

## Limitations
- The supplied files did not include `data-dictionary.csv`; field meanings are taken from the Learning Guide.
- The dataset does not define clock frequency, reset timing, or whether the expected output is combinational or registered. This submission explicitly assumes a synchronous registered output.
- Missing and invalid values are rejected by the pre-validation procedure; they are not represented as 0.

## Reproduction
1. Keep `original_practice_data.csv` unchanged.
2. Review the assumptions and equation above.
3. Open the Verilog source and testbench in a simulator.
4. Run the testbench and save simulator output as evidence.
5. Review all CSV outputs and the report before submission.
