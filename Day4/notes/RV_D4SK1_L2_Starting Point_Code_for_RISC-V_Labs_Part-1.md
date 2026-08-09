# Day 4 – RISC-V CPU Labs (Part 1)

## Overview

This project marks the beginning of the hands-on implementation of a RISC-V processor using the Makerchip development environment. Instead of building every component from scratch, the lab introduces a pre-built CPU shell that provides the essential infrastructure required for processor development.

The provided framework includes instruction memory, register file, data memory, assembler integration, and visualization tools, allowing the focus to remain on implementing and understanding the CPU datapath.

---

## Features

- Pre-configured RISC-V CPU shell
- Integrated instruction memory
- Register file infrastructure
- Data memory support
- Built-in RISC-V assembler
- Preloaded assembly test program
- Makerchip visualization tools
- Debugging support
- M4 macro-based infrastructure

---

## Concepts Covered

- CPU shell architecture
- Instruction memory initialization
- Register file operations
- Data memory organization
- RISC-V assembler integration
- Makerchip development workflow
- M4 macro preprocessing
- Visualization-assisted debugging
- Reusable hardware infrastructure

---

## Project Description

This lab introduces the reusable CPU shell that serves as the starting point for building a RISC-V processor. The shell contains several pre-implemented components, including instruction memory, register file, and data memory, allowing processor functionality to be developed incrementally.

An integrated RISC-V assembler automatically converts assembly programs into machine instructions that are loaded into instruction memory. A sample assembly program is already included to verify processor behavior during development.

The project also demonstrates how Makerchip provides visualization and debugging capabilities, making it easier to observe datapath activity and validate processor operation throughout the implementation process.

---

## Learning Outcomes

After completing this project, the following concepts are understood:

- Organization of the RISC-V CPU shell
- Instruction memory initialization
- Register file infrastructure
- Data memory support
- RISC-V assembler workflow
- Makerchip visualization and debugging tools
- M4 macro preprocessing
- Reusable hardware development methodology

---

## Technologies Used

- TL-Verilog
- Makerchip IDE
- RISC-V ISA
- M4 Macro Preprocessor
- Digital Logic Design

---

## Conclusion

This project establishes the hardware framework used for the remaining processor implementation labs. With the core infrastructure already available, subsequent labs focus on implementing the CPU datapath, control logic, and instruction execution while using Makerchip's visualization tools to verify and debug the processor.