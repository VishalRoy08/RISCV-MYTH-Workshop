# Day 4 – Lab 4: Immediate Decode Logic for RV-ISBUJ Instructions

## Overview

In this lab, I implemented the immediate decoding logic for different RISC-V instruction formats. Since each instruction format stores its immediate field differently, the decoder reconstructs a common 32-bit immediate value by selecting the appropriate instruction bits, concatenating them, and applying sign extension when required.

This implementation enables the processor to correctly interpret constants, branch offsets, jump targets, and memory address offsets.

## Objectives

- Implement immediate decoding for RV-ISBUJ instruction formats
- Generate a 32-bit immediate value for each supported instruction
- Perform sign extension for signed immediates
- Use concatenation and bit replication operators
- Select immediate format based on instruction type

## Features Implemented

- Immediate extraction for:
  - I-Type instructions
  - S-Type instructions
  - B-Type instructions
  - U-Type instructions
  - J-Type instructions
- Instruction-type dependent decoding
- Sign extension using the instruction sign bit
- Bit concatenation to reconstruct split immediate fields
- Generation of a unified 32-bit immediate output

## Key Concepts Learned

### Immediate Formats

Each RISC-V instruction format places its immediate bits in different locations. The decoder reconstructs the correct immediate based on the detected instruction type.

### Sign Extension

Signed immediates preserve their value by extending the most significant bit (sign bit) into the unused upper bits of the 32-bit result.

### Concatenation

Multiple instruction bit fields can be joined together to form the complete immediate value.

### Bit Replication

Bit replication simplifies sign extension by duplicating the sign bit across multiple upper bits.

### Combinational Decode Logic

Immediate generation is performed entirely through combinational logic without requiring sequential elements.

## Immediate Decode Flow

```text
Instruction
      │
      ▼
Determine Instruction Type
      │
      ▼
Extract Immediate Bits
      │
      ▼
Concatenate Fields
      │
      ▼
Apply Sign Extension
      │
      ▼
Generate 32-bit Immediate
```

## Hardware Insight

Immediate decoding is a wiring operation rather than an arithmetic computation. The hardware reconstructs the required value by selecting instruction bits, concatenating them, and extending the sign where necessary.

## Skills Gained

- Immediate field extraction
- RISC-V instruction format decoding
- Sign extension techniques
- Bit concatenation
- Bit replication
- Combinational datapath design
- Instruction-dependent decoding
- 32-bit immediate generation

## Outcome

After completing this lab, I successfully implemented the immediate decode unit capable of generating properly formatted 32-bit immediate values for multiple RISC-V instruction formats. This prepares the processor for arithmetic operations, memory access, branching, and jump instructions that depend on immediate operands.