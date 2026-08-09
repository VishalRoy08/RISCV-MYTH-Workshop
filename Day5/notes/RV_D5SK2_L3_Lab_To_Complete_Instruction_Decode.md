# Day 5 – Completing RV32I Instruction Decode

## Overview

This lab expands the instruction decoder to support nearly the complete RV32I base instruction set. Building upon the basic decoder implemented in earlier labs, additional arithmetic, logical, shift, comparison, load, and store instructions are recognized by generating the appropriate decode signals from the instruction fields. This significantly broadens the range of instructions that the processor can execute.

## Objectives

- Extend instruction decode coverage for RV32I
- Decode arithmetic and logical instructions
- Add support for shift and comparison operations
- Decode load and store instructions
- Generate instruction-specific control signals
- Improve overall ISA coverage

## Key Concepts Covered

- RV32I instruction decoding
- Opcode interpretation
- `funct3` and `funct7` decoding
- Arithmetic instruction identification
- Logical operation decoding
- Shift instruction decoding
- Comparison instruction decoding
- Load and store classification

## Implementation Highlights

### Expanded Instruction Decoder

The processor's decode logic is extended to recognize a much larger portion of the RV32I instruction set. Additional decode signals are generated using combinations of the instruction's opcode, `funct3`, and `funct7` fields.

### Arithmetic and Logical Instructions

Support is added for several arithmetic and logical operations, enabling the processor to identify a wider variety of ALU instructions during the decode stage.

### Shift and Comparison Operations

The decoder is enhanced to distinguish shift instructions and comparison operations, allowing later execution stages to perform the appropriate computations.

### Load Instruction Grouping

Instead of generating separate decode signals for each load variant, all load instructions are temporarily grouped under a single load indicator. This simplifies the decoder while still allowing memory-read operations to be identified.

### Store Instruction Support

Store instructions are also decoded, preparing the processor for writing data from registers into memory during future execution stages.

## Result

After extending the decode logic:

- The processor recognizes nearly the complete RV32I instruction set.
- Arithmetic, logical, shift, comparison, load, and store instructions are successfully identified.
- The decoder produces richer control information for downstream pipeline stages.
- The CPU becomes capable of supporting a much broader range of programs.

## Learning Outcomes

Through this lab, I learned how to:

- Expand an instruction decoder for a larger ISA
- Decode instructions using opcode, `funct3`, and `funct7`
- Generate instruction-specific control signals
- Simplify decode logic through instruction grouping
- Prepare the processor for additional execution and memory operations

## Conclusion

This lab marks a significant milestone in the CPU implementation by extending instruction decoding beyond a minimal instruction subset. With support for most RV32I instructions, the processor is now equipped with a comprehensive decode stage that enables more complete program execution in subsequent labs.