# Day 4 – Branch Instruction Implementation

## Overview

This lab extends the RISC-V processor by adding support for conditional branch instructions, enabling the CPU to alter program execution based on comparison results. Branch logic is integrated with the decode and register file stages to evaluate conditions and determine whether execution should continue sequentially or jump to a target address.

The implementation covers:

- Conditional branch execution
- Branch comparison logic
- Signed and unsigned comparisons
- Branch decision generation
- Decode integration
- Control flow support

---

## Objectives

- Implement branch condition evaluation.
- Generate a branch decision signal for supported instructions.
- Differentiate between signed and unsigned comparisons.
- Integrate branch logic into the processor datapath.
- Enable loop execution through conditional branching.

---

## Branch Instructions Implemented

The processor supports the following RISC-V branch instructions:

| Instruction | Description |
|------------|-------------|
| BEQ | Branch if Equal |
| BNE | Branch if Not Equal |
| BLT | Branch if Less Than (Signed) |
| BGE | Branch if Greater Than or Equal (Signed) |
| BLTU | Branch if Less Than (Unsigned) |
| BGEU | Branch if Greater Than or Equal (Unsigned) |

---

## Implementation Summary

The branch unit compares values read from the register file and evaluates the branch condition according to the decoded instruction.

For each instruction:

- Equality branches compare both operands directly.
- Signed branches interpret operands as signed values.
- Unsigned branches perform normal unsigned comparisons.
- Non-branch instructions automatically generate a "not taken" result.

The final branch decision is represented by a dedicated control signal that determines whether the Program Counter should continue sequentially or redirect to the branch target.

---

## Branch Evaluation Flow

```
Instruction Fetch
        ↓
Instruction Decode
        ↓
Read Source Registers
        ↓
Evaluate Branch Condition
        ↓
Generate Branch Decision
```

---

## Key Concepts Learned

- Conditional program execution
- Branch instruction decoding
- Register operand comparison
- Signed vs. unsigned arithmetic comparisons
- Branch decision generation
- Control-flow implementation in a processor
- Integration of branch logic into the execution stage

---

## Result

After completing this lab, the processor is capable of making runtime control-flow decisions using conditional branch instructions. This enables loop execution and conditional program paths, bringing the CPU closer to supporting complete RISC-V program execution.