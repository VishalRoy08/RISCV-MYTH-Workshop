# Day 2 – Session 5: Sum of Numbers from 1 to N Using RISC-V Assembly

## Overview

This session demonstrates how a simple summation program can be implemented using **RISC-V assembly language** instead of performing all computations in C. The focus is on understanding how the **Application Binary Interface (ABI)** enables communication between C and assembly functions.

---

## Program Flow

The execution sequence is as follows:

```text
C Program
    │
    ▼
Call Assembly Function
    │
    ▼
Execute Loop in Assembly
    │
    ▼
Return Result
    │
    ▼
Display Output
```

This illustrates how high-level code and low-level assembly work together.

---

## Using ABI Registers

The assembly function follows the RISC-V ABI convention for passing parameters and returning values.

Some registers used during execution include:

| Register | Role |
|----------|------|
| `a0` | Input argument and return value |
| `a1` | Upper limit of the loop |
| `a2` | Stores the loop limit |
| `a3` | Loop counter |
| `a4` | Running sum |

Using standard ABI registers ensures compatibility between C code and assembly routines.

---

## Algorithm

The assembly routine performs the following steps:

1. Receive the input values from the C program.
2. Initialize the counter and accumulator registers.
3. Add the current counter value to the running sum.
4. Increment the counter.
5. Repeat until the loop limit is reached.
6. Move the final result into `a0` and return to the calling function.

---

## Assembly Concepts Learned

During this example, the following concepts were introduced:

- Function calls between C and assembly
- Register-based parameter passing
- Returning values using ABI conventions
- Loop implementation using registers
- Basic arithmetic and comparison operations

---

## Why ABI Matters

The ABI provides a common set of rules for:

- Passing function arguments
- Returning results
- Register usage
- Interoperability between compiled C code and handwritten assembly

Without these conventions, functions written in different languages would not communicate correctly.

---

## Key Takeaways

- Assembly functions can be called directly from a C program.
- Function arguments are passed through predefined ABI registers.
- The final result is returned using register `a0`.
- Loops in assembly are created using arithmetic and branch instructions.
- Multiple assembly implementations can produce the same result, allowing room for optimization.

---

## Summary

This lecture demonstrated a practical example of integrating C and RISC-V assembly through the Application Binary Interface. It highlighted how registers are used for parameter passing, loop execution, and returning results, providing a deeper understanding of how software interacts with processor hardware.