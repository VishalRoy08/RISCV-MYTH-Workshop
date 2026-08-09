# Day 4 – Lab 7: Individual Instruction Decode

## Overview

In this lab, I extended the instruction decoder to recognize individual RISC-V instructions rather than just their instruction formats. By combining key instruction fields into a single decode vector, the processor can efficiently identify specific operations using pattern matching.

This implementation forms the basis of the processor's control logic, allowing different instructions to generate their own dedicated decode signals.

## Objectives

- Decode individual RISC-V instructions
- Generate instruction-specific control signals
- Create a unified decode vector
- Perform instruction matching using wildcard patterns
- Simplify instruction identification through combinational logic

## Features Implemented

- Individual instruction decode signals
- Decode vector construction
- Combined `funct7`, `funct3`, and opcode matching
- Wildcard-based instruction comparison
- Branch instruction identification
- Support for instructions used in the provided test program

## Key Concepts Learned

### Decode Vector

Instead of comparing multiple instruction fields independently, the decoder combines the important fields into a single vector. This enables efficient pattern matching for each instruction.

### Pattern Matching

Each instruction is recognized by comparing the decode vector against predefined instruction encodings. Wildcard matching allows unused bits to be ignored where appropriate.

### Instruction-Specific Signals

Once an instruction is identified, a dedicated decode signal is generated. These signals are later used to control the ALU, register file, branch logic, and other datapath components.

### Wildcard Comparison

The `==?` operator supports don't-care bits during comparisons, making instruction decoding simpler and reducing unnecessary matching conditions.

### Control Signal Generation

The decoded instruction signals serve as the foundation for generating the control logic required during instruction execution.

## Instruction Decode Flow

```text
Fetched Instruction
        │
        ▼
Extract funct7, funct3, Opcode
        │
        ▼
Build Decode Vector
        │
        ▼
Pattern Match Instruction
        │
        ▼
Generate Instruction Decode Signal
```

## Hardware Insight

Modern processors rely on combinational pattern matching to identify instructions quickly. Grouping instruction fields into a single decode vector simplifies hardware implementation, improves readability, and makes the decoder easier to extend as additional instructions are supported.

## Skills Gained

- Individual instruction decoding
- Decode vector construction
- Pattern matching techniques
- Wildcard comparisons
- Instruction classification
- Combinational control logic
- RISC-V instruction recognition
- Processor decode stage implementation

## Outcome

After completing this lab, I successfully implemented instruction-specific decoding for the RISC-V CPU. The processor can now distinguish individual instructions by matching their encoded fields, enabling accurate control signal generation for subsequent execution stages.