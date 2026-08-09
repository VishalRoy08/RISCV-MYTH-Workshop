# Lab 31 – Calculator with Single Value Memory

## Overview

This project extends the pipelined calculator by adding a **single-value memory** feature. In addition to performing arithmetic operations, the calculator can now store a computed result and retrieve it later using dedicated memory operations.

The design demonstrates how persistent state can be integrated into a pipelined datapath using TL-Verilog, enabling memory storage and recall while maintaining proper pipeline timing.

---

## Objectives

* Add memory functionality to a pipelined calculator.
* Implement value storage and recall operations.
* Understand state retention through recirculation.
* Learn how memory updates are controlled in sequential hardware.
* Explore feedback paths in a pipelined design.

---

## Concepts Covered

* Stateful hardware design
* Memory storage and recall
* Pipeline recirculation
* Feedback paths
* State update multiplexers
* Retain logic
* Reset-controlled initialization
* Functional clock gating
* Timing-aware state updates

---

## Project Description

The calculator supports standard arithmetic operations along with two additional memory functions:

* **MEM** – Stores the current calculator output into memory.
* **RECALL** – Retrieves the stored value for future calculations.

The stored value behaves as persistent state, remaining available across clock cycles until it is explicitly updated. A recirculation path allows the memory contents to be retained automatically whenever no store operation is requested.

---

## Supported Operations

| Operation    | Description                          |
| ------------ | ------------------------------------ |
| Add          | Adds two operands                    |
| Subtract     | Subtracts one operand from another   |
| Multiply     | Multiplies two operands              |
| Divide       | Divides one operand by another       |
| Recall       | Retrieves the stored memory value    |
| Memory Store | Saves the current output into memory |

---

## Working Principle

```text
Input Operands
      │
      ▼
Arithmetic Unit
      │
      ▼
Calculator Output
      │
      ▼
Memory Control Logic
      │
 ┌────┼──────────────┐
 │    │              │
Reset Retain     Store Value
 │    │              │
 └────┴──────────────┘
        │
        ▼
Stored Memory
        │
        ▼
Recall for Future Operations
```

---

## Implementation Highlights

* Introduces a dedicated memory register for storing calculator results.
* Uses a multiplexer to determine the next memory value.
* Preserves stored data automatically when no memory update is requested.
* Supports recall without modifying the stored value.
* Maintains pipeline timing through explicit recirculation.

---

## Memory Update Behavior

The memory logic supports three operating modes:

### Reset

The stored value is initialized to zero during reset.

### Retain

If no memory write operation is requested, the previously stored value is preserved.

### Memory Store

When the memory operation is selected, the current calculator output is captured and stored for future recall.

---

## Expected Behavior

During simulation:

* Arithmetic operations execute normally.
* The MEM operation stores the current result.
* The RECALL operation retrieves the previously stored value.
* Memory contents remain unchanged until another store operation occurs.
* Reset clears the stored value before normal execution resumes.

---

## Learning Outcomes

Through this lab, I learned how to:

* design hardware with persistent state
* implement memory storage and recall
* build recirculating feedback paths
* control state updates using multiplexers
* synchronize memory operations within a pipeline
* understand sequential state management in TL-Verilog
* analyze memory behavior using waveform visualization

---

## Tools Used

* Makerchip IDE
* TL-Verilog
* M4 Macro Preprocessor
* Verilator Simulation

---

## Applications

The concepts explored in this project are widely used in:

* processor register files
* accumulator-based architectures
* embedded controllers
* arithmetic processing units
* digital signal processing hardware
* sequential control systems

---

## Conclusion

This lab demonstrates how memory can be integrated into a pipelined calculator using TL-Verilog. By combining recirculating state, controlled memory updates, and feedback-based design, the calculator evolves from a simple arithmetic unit into a more capable stateful system capable of storing and reusing previously computed results.
