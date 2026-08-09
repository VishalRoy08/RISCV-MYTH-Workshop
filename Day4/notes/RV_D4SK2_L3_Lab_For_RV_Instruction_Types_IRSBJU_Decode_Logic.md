# Day 4 – RISC-V Instruction Decode Logic

## Overview

This project implements the Instruction Decode (ID) stage of the RISC-V processor. After instructions are fetched from instruction memory, the CPU must determine their purpose before execution can begin. The decode logic analyzes the instruction encoding, identifies the instruction format, and generates the signals required by the datapath.

This stage bridges the gap between raw machine code and meaningful processor operations by classifying instructions according to the RISC-V ISA.

---

## Highlights

- Instruction decode stage implementation
- Opcode-based instruction classification
- Support for RISC-V instruction formats
- Instruction type identification
- Wildcard pattern matching
- Field extraction from machine instructions
- Combinational decode logic
- Decode signal generation

---

## Key Concepts

- Instruction Decode (ID)
- Opcode decoding
- RISC-V instruction formats
- Instruction field extraction
- Pattern matching
- Wildcard (`==?`) comparisons
- Don't care bits
- Control signal generation
- Combinational logic

---

## Project Description

This lab introduces the logic responsible for interpreting fetched RISC-V instructions. The processor examines the opcode field to determine the instruction format before extracting the remaining instruction fields required for execution.

Instead of executing instructions directly from their binary representation, the decode unit translates machine code into meaningful control signals. Wildcard pattern matching is used to simplify opcode recognition, allowing groups of related instructions to be identified efficiently while ignoring irrelevant bit positions.

The generated decode signals provide the foundation for subsequent stages of the processor, including ALU operations, register access, memory transactions, branch decisions, and write-back control.

---

## Learning Outcomes

After completing this project, the following concepts are understood:

- Purpose of the Instruction Decode stage
- Opcode-based instruction classification
- RISC-V instruction format identification
- Instruction field extraction
- Wildcard pattern matching using don't care bits
- Combinational decode logic
- Decode signal generation
- Relationship between ISA encoding and hardware implementation

---

## Technologies Used

- TL-Verilog
- Makerchip IDE
- RISC-V ISA
- Digital Logic Design
- CPU Datapath Design

---

## Conclusion

This project implements the Instruction Decode stage, enabling the processor to recognize and classify RISC-V instructions after they are fetched from memory. By translating binary instruction encodings into control signals, the decode unit provides the information required for every major component of the processor, forming the central control stage of the CPU datapath.