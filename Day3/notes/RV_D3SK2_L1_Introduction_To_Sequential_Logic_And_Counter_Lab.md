# Day 3 – Session 5: Introduction to Sequential Logic and Counter Lab

## Overview

This lecture introduces **sequential logic**, where circuit outputs depend not only on the current inputs but also on previously stored values. Key concepts such as clocks, flip-flops, reset signals, counters, and state-based circuit design are demonstrated using TL-Verilog and Makerchip.

---

## Combinational vs Sequential Logic

Unlike combinational circuits, sequential circuits include memory elements that retain information between clock cycles.

```text
Inputs
   │
   ▼
Combinational Logic
   │
   ▼
Stored State (Flip-Flops)
   │
   ▼
Next Clock Cycle
```

This stored state allows digital systems to perform time-dependent operations.

---

## Clock and Flip-Flops

A **clock** synchronizes circuit operation by updating stored values at regular intervals.

The **D flip-flop** is introduced as the basic storage element that:

- Stores one bit of data
- Updates its output on the active clock edge
- Preserves the value until the next update

A **reset** signal initializes the circuit to a known starting state before normal operation begins.

---

## Sequential State Machines

Sequential circuits can be viewed as **state machines**, where the current state determines the next state after each clock cycle.

The execution cycle follows:

```text
Current State
      │
      ▼
Combinational Logic
      │
      ▼
Next State
      │
      ▼
Clock Edge
      │
      ▼
Updated State
```

This process repeats continuously while the clock is running.

---

## Fibonacci Sequence Example

The lecture demonstrates a hardware implementation of the Fibonacci sequence.

Each new value is calculated by adding the previous two stored values, with flip-flops preserving the required history across clock cycles.

TL-Verilog's previous-cycle notation is used to reference earlier values, making sequential logic easier to describe.

---

## Counter Lab

A simple **free-running counter** is implemented.

The counter:

- Starts from an initial value
- Increments by one every clock cycle
- Demonstrates how sequential logic maintains and updates state over time

This example reinforces the concepts of clocks, registers, and state transitions.

---

## Key Takeaways

- Sequential logic stores information between clock cycles.
- Flip-flops provide the memory required for sequential circuits.
- Clock signals synchronize state updates.
- Reset signals initialize hardware to a known state.
- Counters and Fibonacci generators are practical examples of sequential logic.
- TL-Verilog simplifies sequential circuit implementation through timing abstraction.

---

## Summary

This lecture introduces the fundamentals of sequential digital design, highlighting how clocks and flip-flops enable circuits to store and update state over time. Through examples such as a Fibonacci generator and a free-running counter, learners gain practical experience with the concepts that form the foundation of modern processor architecture.