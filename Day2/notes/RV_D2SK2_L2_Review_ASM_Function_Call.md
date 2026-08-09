# Day 2 – Session 6: Review of an Assembly Function Call

## Overview

This session demonstrates how a **C program** can call a **RISC-V assembly function** using the Application Binary Interface (ABI). The previously discussed summation algorithm is now implemented in assembly, showing how arguments are passed, processed, and returned.

---

## Files Used

Two source files are created for this example:

| File | Description |
|------|-------------|
| `1toN_custom.c` | Main C program that calls the assembly function |
| `load.s` | RISC-V assembly implementation of the summation algorithm |

---

## Program Execution Flow

```text
Main C Program
      │
      ▼
Pass Arguments (ABI)
      │
      ▼
Assembly Function
      │
      ▼
Loop Execution
      │
      ▼
Return Result
      │
      ▼
Print Output
```

This demonstrates how C and assembly cooperate during program execution.

---

## Assembly Function

The assembly routine performs the following operations:

- Initializes the required registers.
- Stores the loop limit.
- Repeatedly adds the counter value to the accumulator.
- Increments the counter.
- Continues until the termination condition is met.
- Returns the final sum to the C program.

The function uses a loop and branch instruction to control execution.

---

## ABI Register Usage

The function follows standard RISC-V ABI conventions.

| Register | Purpose |
|----------|---------|
| `a0` | First argument and return value |
| `a1` | Upper limit of the loop |
| `a2` | Stores loop limit |
| `a3` | Loop counter |
| `a4` | Accumulates the sum |

Using these predefined registers allows seamless interaction between C and assembly.

---

## Important Instructions

Some key instructions used in the implementation include:

- `add` – Performs arithmetic operations.
- `addi` – Adds an immediate value to a register.
- `blt` – Branches if one register value is less than another.
- `ret` – Returns control to the calling function.

Together, these instructions implement the complete summation algorithm.

---

## Key Takeaways

- A C program can directly call an assembly routine.
- Function arguments are passed through ABI registers.
- Assembly uses registers for computation instead of variables.
- Branch instructions implement loops in assembly language.
- The computed result is returned through register `a0`.

---

## Summary

This lecture provided a practical implementation of an ABI-based function call using RISC-V assembly. It demonstrated how assembly routines are integrated with C programs, how loops are implemented using branch instructions, and how results are returned following ABI conventions.