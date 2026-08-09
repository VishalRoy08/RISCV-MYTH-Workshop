# Day 4 – RISC-V CPU Labs (Part 2)

## Overview

This project continues the implementation of the RISC-V processor by introducing the visualization and debugging tools available in Makerchip. The focus shifts from building the processor to analyzing its behavior, verifying instruction execution, and understanding how the pipeline responds to control flow changes.

The lab demonstrates how visualization, waveform analysis, and architectural state inspection can be used to validate CPU functionality throughout development.

---

## Features

- CPU visualization tools
- Waveform-based debugging
- Pipeline behavior analysis
- Branch recovery visualization
- Program Counter (PC) tracking
- Register state monitoring
- Pipeline execution tracing
- Protected reference implementation for comparison

---

## Concepts Covered

- CPU visualization
- Pipeline debugging
- Waveform analysis
- Program Counter tracking
- Branch handling
- Wrong-path execution
- Branch recovery
- Pipeline control flow
- Architectural state inspection
- CPU verification techniques

---

## Project Description

This lab introduces the debugging environment used to validate a RISC-V processor implementation. Using Makerchip's visualization tools, the execution of instructions can be observed as they move through the processor pipeline.

Special attention is given to branch instructions, where the processor may temporarily continue fetching sequential instructions before the branch decision is resolved. Once the correct branch target is determined, the Program Counter is redirected, demonstrating branch recovery within the pipeline.

The provided visualization tools also allow inspection of register values, pipeline activity, and execution flow, making it easier to identify implementation errors and compare designs against the reference solution.

---

## Learning Outcomes

After completing this project, the following concepts are understood:

- Using CPU visualization tools for debugging
- Interpreting processor waveforms
- Tracking Program Counter updates
- Understanding pipeline execution flow
- Observing branch recovery behavior
- Identifying wrong-path instruction execution
- Monitoring register activity
- Verifying processor functionality using visualization

---

## Technologies Used

- TL-Verilog
- Makerchip IDE
- RISC-V ISA
- CPU Visualization Tools
- Waveform Analysis

---

## Conclusion

This project demonstrates how visualization and waveform analysis simplify processor verification. By observing pipeline behavior, branch recovery, and architectural state changes, developers can efficiently debug and validate their RISC-V CPU implementations before progressing to more advanced processor features.