# Lab 28 – Validity and Valid-When Condition in TL-Verilog

## Overview

This project demonstrates how **validity-aware design** is implemented in **TL-Verilog** using the Makerchip platform. The objective is to control when computations are considered meaningful by introducing a **valid signal** into a pipelined hardware design.

The lab extends a pipelined Pythagorean-distance example by accumulating computed distances only during valid clock cycles. This illustrates how validity can be used to improve hardware correctness, debugging, and power efficiency.

---

## Objectives

* Understand the concept of validity in TL-Verilog.
* Learn how the `?$valid` construct controls pipeline execution.
* Build a validity-aware accumulator.
* Observe the behavior of valid and invalid pipeline cycles.
* Explore waveform-based debugging in Makerchip.

---

## Concepts Covered

* Validity-aware hardware design
* Valid-when (`?$valid`) conditions
* Pipeline state retention
* Accumulation datapaths
* Sequential feedback
* Automatic random stimulus generation
* Waveform analysis
* TL-Verilog syntax
* M4 macro preprocessing

---

## Project Description

The design repeatedly computes a value and maintains a running total using an accumulator. Rather than updating the accumulated value every clock cycle, updates occur only when the pipeline indicates that the current computation is valid.

When a cycle is marked invalid, the accumulator preserves its previous value instead of incorporating meaningless data. This demonstrates how validity prevents incorrect state updates in sequential hardware.

---

## Design Flow

```
Random Input Generation
          │
          ▼
Pipeline Computation
          │
          ▼
Validity Check (?$valid)
          │
      ┌───┴────┐
      │        │
 Valid      Invalid
      │        │
      ▼        ▼
Update     Hold Previous
Accumulator   Value
      │
      ▼
Running Total
```

---

## Features

* Validity-controlled pipeline execution
* Running accumulation of computed values
* State preserved during invalid cycles
* Automatic pipeline validity propagation
* Interactive waveform visualization
* Random input generation provided by Makerchip

---

## Implementation Highlights

* Uses the `?$valid` construct to guard pipeline logic.
* Demonstrates sequential state updates using an accumulator.
* Relies on Makerchip's automatically generated stimulus for testing.
* Uses TL-Verilog pipeline abstraction without manually managing flip-flops.

---

## Expected Behavior

During simulation:

* Random input values are generated automatically.
* The pipeline computes new results continuously.
* The accumulator updates only on valid cycles.
* Invalid cycles retain the previous accumulated value.
* Waveforms clearly distinguish meaningful and ignored computations.

---

## Learning Outcomes

After completing this lab, I gained practical experience with:

* validity-aware pipeline design
* conditional state updates
* TL-Verilog pipeline syntax
* sequential accumulation
* debugging using waveforms
* Makerchip simulation workflow
* validity propagation across pipeline stages

---

## Tools Used

* Makerchip IDE
* TL-Verilog
* M4 Macro Preprocessor
* Verilator (simulation backend)

---

## Applications

The concepts demonstrated in this lab are widely used in:

* Processor pipelines
* DSP architectures
* Streaming data processors
* Accumulator-based arithmetic units
* Low-power digital systems
* Hardware control logic

---


## Conclusion

This lab demonstrates how validity can be incorporated into a pipelined hardware design to ensure that only meaningful computations modify system state. By combining TL-Verilog's timing abstraction with validity-aware execution, the design becomes easier to debug, more robust against invalid data, and better suited for efficient hardware implementation.
