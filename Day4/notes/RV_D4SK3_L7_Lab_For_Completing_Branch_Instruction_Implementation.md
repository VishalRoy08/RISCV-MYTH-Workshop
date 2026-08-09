# Day 4 – Completing Branch Instruction Implementation

## Overview

This lab finalizes the implementation of branch instructions by enabling the Program Counter (PC) to redirect execution when a branch condition is satisfied. Along with evaluating branch conditions, the processor now calculates the destination address and selects the appropriate next PC, allowing programs to execute loops and conditional code correctly.

The implementation includes:

- Branch target address calculation
- Program Counter (PC) redirection
- Branch offset handling
- Next PC selection logic
- Pipeline timing considerations
- Loop execution support

---

## Objectives

- Compute the correct target address for branch instructions.
- Update the Program Counter based on the branch decision.
- Support both forward and backward branch offsets.
- Integrate branch target logic with the existing PC update mechanism.
- Verify correct execution of looping programs.

---

## Implementation Summary

Once a branch instruction is identified as taken, the processor computes the destination address by adding the branch immediate offset to the Program Counter of the branch instruction.

The Next PC logic is updated to choose between:

- The sequential instruction address (`PC + 4`)
- The calculated branch target address

Pipeline timing is also considered so that branch decisions made by earlier instructions correctly influence the Program Counter used for fetching subsequent instructions.

During verification, the register file write path was completed by connecting the ALU result to the register file write-data input. This ensured that register values were updated correctly, allowing the sample program to execute successfully.

---

## Branch Execution Flow

```text
Instruction Fetch
        ↓
Instruction Decode
        ↓
Evaluate Branch Condition
        ↓
Calculate Branch Target
        ↓
Select Next PC
        ↓
Fetch Next Instruction
```

---

## Key Concepts Learned

- Branch target address computation
- Program Counter redirection
- Sequential vs. branch-based execution
- Handling signed branch offsets
- Pipeline-aware control flow
- Loop implementation using branches
- Integration of branch logic with PC update circuitry
- End-to-end verification of processor execution

---

## Result

Upon completing this lab, the processor can correctly execute conditional branches by updating the Program Counter to the appropriate target address whenever a branch is taken. This enables proper loop execution and conditional program flow, allowing the RISC-V CPU to successfully run the provided summation program from 1 to 9.