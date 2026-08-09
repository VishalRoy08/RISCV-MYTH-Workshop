# Day 3 – Session 6: Sequential Calculator Lab

## Overview

This lecture extends the previous combinational calculator by introducing **sequential behavior**. It also covers Verilog number representations, bit-width specification, and how registers allow hardware to retain values across clock cycles.

---

## Verilog Constants

Verilog supports constants with explicitly defined bit widths using the following format:

```text
<width>'<base><value>
```

Common number bases include:

| Base | Description |
|------|-------------|
| `d` | Decimal |
| `h` | Hexadecimal |
| `b` | Binary |

Specifying the width ensures that hardware signals have the intended size.

---

## Bit Widths and Data Handling

The lecture explains how hardware tools handle values of different sizes.

Important concepts include:

- Automatic zero extension for smaller values
- Truncation when assigning larger values to smaller signals
- Default integer sizing when no width is specified

Understanding these behaviors helps prevent unexpected results during hardware design.

---

## Unknown (`X`) Values

Verilog allows signals to have an **unknown (`X`)** state, representing uninitialized or undefined values.

These values are useful for:

- Detecting design errors
- Identifying missing initialization
- Debugging hardware logic

The lecture also notes that some simulators, such as Verilator, operate using only two logic states (`0` and `1`) and therefore do not model `X` values.

---

## Sequential Calculator

Unlike the previous calculator, the sequential version **remembers its previous output**.

The design includes:

- Registers to store the last computed result
- Arithmetic operations performed every clock cycle
- Feedback of the stored result into the next calculation
- Reset logic to initialize the calculator

This demonstrates how memory elements enable stateful hardware behavior.

---

## Role of Flip-Flops

The calculator stores its result using a bank of flip-flops, allowing the output of one cycle to become the input for the next.

This feedback mechanism is commonly used in:

- Accumulators
- Registers
- Arithmetic processing units
- Processor datapaths

---

## Key Takeaways

- Verilog supports decimal, hexadecimal, and binary constants with explicit bit widths.
- Signal width directly affects hardware behavior through extension and truncation.
- Unknown (`X`) values assist in hardware debugging.
- Sequential circuits retain information using flip-flops.
- A sequential calculator performs operations using both current inputs and previously stored results.

---

## Summary

This lecture combines Verilog language features with sequential circuit design. By implementing a calculator that stores and reuses previous results, learners gain practical experience with state retention, clocked logic, and the importance of registers in digital systems.