# Day 4 – Program Counter (PC) Implementation

## Overview

This project implements the first functional block of the RISC-V processor: the Program Counter (PC). The PC is responsible for controlling instruction flow by generating the address of the next instruction to execute.

The initial implementation focuses on sequential execution, where the processor advances through instructions in order by incrementing the PC by the instruction size. Special attention is given to reset behavior to ensure execution begins from the correct starting address.

---

## Features

- Sequential Program Counter implementation
- Byte-addressed instruction sequencing
- PC increment by instruction size
- Reset-aware PC initialization
- Previous-cycle reset handling
- Continuous PC feedback path
- Next PC generation logic
- Foundation for future branch support

---

## Concepts Covered

- Program Counter (PC)
- Sequential instruction execution
- Byte-addressed memory
- Next PC computation
- State recirculation
- Reset handling
- Previous-cycle state references
- Instruction fetch sequencing
- Control flow initialization

---

## Project Description

This lab implements the logic responsible for generating the next instruction address within a single-cycle RISC-V processor. Initially, the processor assumes that instructions execute sequentially, allowing the Program Counter to advance by four bytes after every instruction.

To guarantee correct execution from the beginning of the program, the reset logic is carefully designed so that the first instruction is fetched from address **0x00000000** rather than skipping directly to the next instruction. This is achieved by using the previous reset state when updating the Program Counter.

The completed design establishes the feedback mechanism that continuously updates the PC each clock cycle, forming the basis for future enhancements such as branch and jump instructions.

---

## Learning Outcomes

After completing this project, the following concepts are understood:

- Role of the Program Counter in a processor
- Sequential instruction execution
- Byte-addressed instruction memory
- Next PC calculation
- State feedback using flip-flops
- Reset-aware initialization techniques
- Previous-cycle state handling
- Foundation of processor control flow

---

## Technologies Used

- TL-Verilog
- Makerchip IDE
- RISC-V ISA
- Digital Logic Design
- CPU Datapath Design

---

## Conclusion

This project establishes the Program Counter as the central control element for instruction sequencing in the RISC-V processor. With reliable PC generation and reset behavior in place, the processor is prepared for subsequent stages of development, including instruction fetching, branching, and complete datapath implementation.