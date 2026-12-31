# Task 03: Simulate Testbench — Digital Controller

## 1. About This Task
Swynex Technologies VLSI Design Internship — Task 03.
Objective: simulate a self-checking Verilog testbench for the digital controller (`digital_controller.v`), compare observed outputs against expected values across all 16 truth-table combinations plus a missing/unknown input case (`x`), and log the validation results. All inputs are synthetic practice data.

## 2. Files
* `practice-data (1).csv` — original synthetic input (unmodified)
* `data-dictionary (1).csv` — field definitions (unmodified)
* `validation-template (1).csv` — blank validation template (unmodified)
* `submission-checklist (1).pdf` — task checklist (unmodified)
* `digital_controller.v` — combinational Verilog module (DUT)
* `tb_digital_controller.v` — self-checking testbench checking T01–T16 and `MISS` (`x`)
* `validation-results.csv` — validation test log
* `simulation-output.png` — EDA Playground console output screenshot
* `README.md` — task summary

## 3. Logic Rules & Assumptions
* **Boolean equation:** `out = (~reset) & enable & input_a & input_b`
* **Logic type:** Combinational (no clock column in dataset; if implemented as synchronous RTL, assume rising-edge triggered `posedge clk`).
* **Reset:** Active-high (`reset = 1`), highest priority. Forces `out = 0` for rows T09–T16.
* **Enable:** Active-high (`enable = 1`). When `reset = 0` and `enable = 0`, `out = 0` for rows T01–T04.
* **Unknown input handling:** Unknown (`x`) on `input_a` propagates to `out = x` when `reset = 0`, `enable = 1`, and `input_b = 1` (checked using `===` case equality).

## 4. Simulation Results
Simulated on **EDA Playground** using **Icarus Verilog 12.0** (`-Wall -g2012`):
* **T01–T07:** `expected = 0`, `observed = 0` (`PASS`)
* **T08 (`reset=0, enable=1, a=1, b=1`):** `expected = 1`, `observed = 1` (`PASS`)
* **T09–T16 (`reset=1`):** `expected = 0`, `observed = 0` (`PASS`)
* **Truth Table Summary:** `16 / 16 PASS`
* **MISS (`reset=0, enable=1, a=x, b=1`):** `expected = x`, `observed = x` (`PASS`)

## 5. How to Reproduce
1. Open [EDA Playground](https://www.edaplayground.com/).
2. Paste `tb_digital_controller.v` into `testbench.sv` and `digital_controller.v` into `design.sv`.
3. Select **Icarus Verilog 12.0** under **Tools & Simulators**.
4. Click **Run** and compare the console log against `validation-results.csv`.

## 6. Tools & Limitations
* **Tools:** VS Code, EDA Playground, Icarus Verilog 12.0 (`-Wall -g2012`).
* **Limitations:** Functional simulation only (no synthesis, timing, or gate-delay modeling); synthetic practice data only.