# Lab 29 – Total Distance Accumulator Using TL-Verilog

## Overview

This project implements a **stateful distance accumulator** using **TL-Verilog** on the Makerchip platform. Building upon the previous pipelined Pythagorean distance calculation, the design continuously accumulates computed distances while maintaining correctness across valid, invalid, and reset conditions.

The primary objective is to demonstrate how sequential state can be preserved and updated in a pipelined architecture using transaction-level constructs.

---

## Objectives

* Implement a running total of computed distances.
* Understand state retention in pipelined hardware.
* Learn how previous transaction values are reused.
* Handle valid and invalid pipeline cycles correctly.
* Explore reset behavior in a multi-stage pipeline.

---

## Concepts Covered

* Stateful pipeline design
* Running accumulators
* Pipeline recirculation
* Previous transaction access (`>>1`)
* Validity-aware state updates
* Pipeline reset propagation
* Transaction consistency
* Ternary operator multiplexers

---

## Project Description

The circuit repeatedly calculates a distance value and adds it to a stored running total. Unlike temporary pipeline signals, the accumulated distance is persistent and represents the system's current state.

Whenever a valid transaction reaches the accumulation stage, the newly computed distance is added to the previous total. During invalid transactions, the accumulator simply preserves its existing value. This prevents incorrect updates while maintaining continuous state.

---

## Design Flow

```text
Random Input Values
        │
        ▼
Distance Computation
        │
        ▼
Pipeline Processing
        │
        ▼
Validity Check
   ┌───────────────┐
   │               │
Valid           Invalid
   │               │
   ▼               ▼
Previous Total   Keep Previous
 + New Distance     Total
        │
        ▼
 Updated Total Distance
        │
        ▼
 Stored for Future Transactions
```

---

## Implementation Highlights

* Uses a dedicated accumulation stage within the pipeline.
* Reuses the previous accumulated value through the `>>1` operator.
* Employs a ternary operator to select between updating or retaining state.
* Integrates reset logic to initialize the accumulator.
* Demonstrates transaction-level state management in TL-Verilog.

---

## Reset Behavior

A global reset initializes the accumulated distance to zero before normal operation begins.

Reset information propagates through the pipeline together with each transaction, ensuring every stage observes a consistent reset state and preventing partial or inconsistent initialization.

---

## Expected Behavior

During simulation:

* Random input values are generated automatically.
* Distance values are calculated each valid transaction.
* Valid transactions update the running total.
* Invalid transactions preserve the previous accumulated value.
* Reset clears the accumulator before computation resumes.
* Waveforms clearly show state progression across pipeline stages.

---

## Learning Outcomes

Through this lab, I learned how to:

* design stateful pipelined hardware
* implement running accumulators
* access previous transaction data using `>>1`
* preserve state during invalid transactions
* synchronize reset across multiple pipeline stages
* maintain transaction consistency in TL-Verilog
* debug sequential hardware using Makerchip waveforms

---

## Tools Used

* Makerchip IDE
* TL-Verilog
* M4 Macro Preprocessor
* Verilator Simulation

---

## Applications

The techniques demonstrated in this project are commonly used in:

* processor pipelines
* digital signal processing systems
* performance counters
* statistical accumulators
* streaming data processors
* hardware monitoring and measurement units

---


## Conclusion

This lab demonstrates how persistent state can be maintained within a pipelined hardware design using TL-Verilog. By combining transaction-level state retention, validity-aware updates, and synchronized reset handling, the design accurately accumulates results across multiple pipeline transactions while preserving correctness throughout execution.
