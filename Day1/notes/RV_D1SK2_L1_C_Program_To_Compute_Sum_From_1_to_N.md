# Day 1 – Session 4: C Program to Compute the Sum from 1 to N

## Introduction

This session introduces a simple C program that calculates the sum of integers from **1 to N**. The example is later used to demonstrate how a C program is compiled into RISC-V assembly and eventually executed by the processor.

---

## Problem Statement

Calculate:

```text
1 + 2 + 3 + ... + N
```

For example, when **N = 5**, the output is:

```text
Sum = 15
```

---

## Program Logic

The program:

- Initializes a variable to store the sum.
- Uses a `for` loop to iterate from **1** to **N**.
- Adds each value to the running total.
- Prints the final result.

---

## Execution Flow

```text
C Program
    ↓
Compiler
    ↓
Assembly Code
    ↓
Machine Code
    ↓
Processor Execution
```

---

## Key Takeaways

- Learned the basic structure of a C program.
- Understood how a loop performs repeated calculations.
- Saw how high-level code is converted into assembly instructions.
- Recognized that arithmetic operations are ultimately executed by the processor hardware.

---

## Summary

This example forms the foundation for upcoming sessions, where the same C program will be compiled using the **RISC-V GCC toolchain** and analyzed at the assembly and hardware levels.