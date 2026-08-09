# Day 3 – Session 3: Basic Multiplexer Implementation and Introduction to Makerchip

## Overview

This lecture introduces the **multiplexer (MUX)**, an essential combinational circuit used to select one input from multiple inputs. It also provides an introduction to the **Makerchip** online platform, where TL-Verilog designs can be developed, simulated, and debugged.

---

## Multiplexer (MUX)

A multiplexer acts as a digital selector by routing one of several input signals to a single output based on the value of a select signal.

### 2-to-1 Multiplexer

A basic 2-input MUX consists of:

- Two data inputs
- One select signal
- One output

Depending on the select signal, one input is forwarded to the output.

---

## Verilog Implementation

A simple MUX can be implemented using the Verilog **ternary operator**:

```verilog
assign out = sel ? in1 : in0;
```

This provides a compact way to describe conditional logic in hardware.

---

## Larger Multiplexers

The lecture extends the concept to multiplexers with multiple inputs.

Topics discussed include:

- Multi-input selection
- One-hot select signals
- Cascading smaller multiplexers
- Default output selection when multiple select lines are active

These techniques are commonly used in processor datapaths and control logic.

---

## Introduction to Makerchip

Makerchip is an online development environment for **TL-Verilog**.

Its features include:

- Writing and editing hardware code
- Running cloud-based simulations
- Viewing generated circuit diagrams
- Inspecting timing waveforms
- Interactive debugging

This eliminates the need for installing local simulation tools.

---

## Debugging Features

Makerchip provides several tools to simplify hardware debugging:

- Waveform viewer for observing signal changes
- Automatic circuit visualization
- Signal highlighting across code and diagrams
- Navigation tools for quickly locating source logic
- Project cloning for creating editable copies

These features make it easier to understand and verify digital designs.

---

## Key Takeaways

- A multiplexer selects one input based on a control signal.
- The Verilog ternary operator provides a concise MUX implementation.
- Larger multiplexers can be constructed by combining smaller ones.
- Makerchip offers an integrated environment for TL-Verilog development.
- Waveforms and circuit diagrams help visualize hardware behavior during simulation.

---

## Summary

This lecture introduced multiplexers as an important building block in digital systems and familiarized learners with the Makerchip platform. Understanding both the hardware functionality of multiplexers and the development workflow in Makerchip lays the foundation for designing more advanced digital circuits in the upcoming sessions.