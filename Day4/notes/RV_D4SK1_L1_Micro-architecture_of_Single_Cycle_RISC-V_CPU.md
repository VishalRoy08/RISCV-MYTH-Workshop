# Day 4 – Architecture of a Single-Cycle RISC-V CPU

## Overview

This project marks the beginning of Day 4, where the focus shifts from learning TL-Verilog fundamentals to understanding the internal architecture of a RISC-V processor. The lab introduces the major hardware components of a single-cycle CPU and explains how they work together to execute instructions from start to finish.

The implementation establishes the foundation for designing a complete processor by exploring the datapath responsible for instruction fetch, decode, execution, memory access, and write-back.

---

## Features

- Program Counter (PC) based instruction sequencing
- Instruction fetching from instruction memory
- Instruction decoding
- Register file with multiple read ports
- Arithmetic Logic Unit (ALU) execution
- Immediate value extraction
- Branch target computation
- Load and store address generation
- Register write-back mechanism
- Complete single-cycle instruction flow

---

## Concepts Covered

- RISC-V ISA vs Microarchitecture
- CPU datapath
- Program Counter (PC)
- Instruction Memory
- Instruction Decode
- Register File
- ALU Operations
- Immediate Generation
- Branch Computation
- Load/Store Instructions
- Memory Address Calculation
- Write-Back Stage
- Instruction Sequencing

---

## Project Description

This lab introduces the overall datapath of a single-cycle RISC-V processor. Instruction execution begins with the Program Counter selecting the next instruction from instruction memory. The fetched instruction is decoded to determine the required operation, source registers, destination register, and any immediate values.

Operands are read from the register file and supplied to the ALU for arithmetic or logical processing. For memory operations, the ALU calculates the effective address before data is loaded from or stored to memory. Once execution is complete, the result is written back into the register file, completing the instruction cycle.

The project demonstrates how all major processor components interact within a simplified single-cycle architecture.

---

## Learning Outcomes

After completing this project, the following concepts are understood:

- Difference between ISA and CPU microarchitecture
- Organization of a single-cycle processor datapath
- Program Counter operation
- Instruction fetch and decode process
- Register file architecture
- ALU functionality
- Immediate value generation
- Branch target computation
- Load and store address calculation
- Register write-back process
- Complete instruction execution flow

---

## Technologies Used

- TL-Verilog
- Makerchip IDE
- RISC-V ISA
- Digital Logic Design
- CPU Datapath Design

---

## Conclusion

This project introduces the core architecture of a single-cycle RISC-V processor and establishes the foundation for future processor implementation. Understanding the interaction between the datapath components prepares for subsequent labs involving pipelining, control logic, hazard handling, and the construction of a complete RISC-V CPU.