# Lab 30 – Cycle Calculator with Validity

## Overview

This project enhances the previously developed pipelined calculator by incorporating **validity-aware execution**. Instead of forcing the output to a fixed value during inactive cycles, the design relies on pipeline validity to determine when computations should be considered meaningful.

The implementation demonstrates how validity simplifies hardware design while improving readability, maintainability, and debugging.

---

## Objectives

* Replace explicit output masking with validity-aware logic.
* Understand how valid signals control pipeline execution.
* Implement reset-aware computation.
* Observe the behavior of valid and invalid pipeline cycles.
* Explore visualization tools available in Makerchip.

---

## Concepts Covered

* Validity-aware pipelines
* Valid-when conditions
* Stateful datapaths
* Feedback paths
* Pipeline recirculation
* Reset-aware execution
* Don't-care values
* Unsigned arithmetic behavior
* Waveform debugging

---

## Project Description

The calculator performs arithmetic operations in a pipelined manner where meaningful computations occur on alternate clock cycles. Rather than assigning zero during inactive cycles, the design marks those cycles as invalid and allows them to contain don't-care values.

Since the calculator output is reused as an input for future operations, the output acts as stored state. Reset logic ensures that this feedback path is initialized correctly before normal computation begins.

---

## Working Principle

```text
Input Values
      │
      ▼
Validity Check
      │
 ┌────┴────┐
 │         │
Valid   Invalid
 │         │
 ▼         ▼
Perform   Ignore
Operation Computation
 │
 ▼
Update Calculator Output
 │
 ▼
Feedback for Next Operation
```

---

## Implementation Highlights

* Uses pipeline validity instead of explicit output zeroing.
* Supports alternating valid and invalid computation cycles.
* Maintains state through output recirculation.
* Combines reset and validity to initialize the feedback path correctly.
* Simplifies datapath logic by allowing invalid cycles to contain don't-care values.

---

## Expected Behavior

During simulation:

* The calculator performs computations only during valid cycles.
* Invalid cycles are ignored without affecting future results.
* Reset initializes the feedback path before normal operation.
* Waveforms clearly distinguish meaningful computations from inactive pipeline cycles.
* Visualization tools help track data movement throughout the pipeline.

---

## Unsigned Arithmetic Observation

One experiment in this lab demonstrates unsigned underflow.

For example:

```text
0 - 12
```

Since the calculator operates on unsigned values, the result wraps around instead of producing a negative number. This illustrates the importance of understanding how arithmetic is interpreted in digital hardware.

---

## Learning Outcomes

By completing this lab, I gained experience with:

* validity-aware hardware design
* pipeline control using valid signals
* reset-aware sequential logic
* feedback-based computation
* transaction-level pipeline behavior
* waveform analysis
* debugging using Makerchip visualization tools
* unsigned arithmetic behavior in digital systems

---

## Tools Used

* Makerchip IDE
* TL-Verilog
* M4 Macro Preprocessor
* Verilator Simulation

---

## Applications

The techniques demonstrated in this project are applicable to:

* pipelined processor datapaths
* arithmetic logic units (ALUs)
* streaming data pipelines
* digital signal processing hardware
* low-power digital systems
* iterative hardware accelerators

---

## Conclusion

This lab demonstrates how validity can simplify the implementation of pipelined hardware by eliminating unnecessary output masking during inactive cycles. Combining validity with reset-aware feedback produces a cleaner and more efficient design while making waveform analysis and debugging significantly easier.
