# Day 2 – Session 1: Introduction to the Application Binary Interface (ABI)

## Overview

This session introduces the **Application Binary Interface (ABI)** and explains its importance in software execution on a processor. The ABI defines the conventions that allow compiled programs, operating systems, and hardware to interact correctly.

It acts as the bridge between high-level software and the underlying processor architecture.

---

## What is an ABI?

The **Application Binary Interface (ABI)** is a set of rules that specifies how binary programs communicate with the operating system and hardware.

It defines conventions for:

- Function calls
- Register usage
- Passing function arguments
- Returning values
- Stack organization
- Memory access

Following a common ABI ensures that programs compiled by different tools remain compatible.

---

## Why is ABI Important?

Without a standard ABI, different programs and libraries would not be able to communicate correctly.

The ABI helps to:

- Ensure compatibility between compiled programs
- Standardize function calling conventions
- Improve software portability
- Enable interaction between user applications and system libraries

---

## ABI in RISC-V

RISC-V follows a well-defined ABI that specifies how its registers should be used.

Some commonly used register categories include:

| Register Type | Purpose |
|---------------|---------|
| `a0–a7` | Function arguments and return values |
| `t0–t6` | Temporary registers |
| `s0–s11` | Saved registers |
| `sp` | Stack pointer |
| `ra` | Return address |

These conventions allow functions to call one another without corrupting important data.

---

## Function Call Process

A typical function call follows these steps:

```text
Caller
   │
   ▼
Pass Arguments
   │
   ▼
Execute Function
   │
   ▼
Return Result
   │
   ▼
Continue Execution
```

The ABI defines how each of these steps is carried out.

---

## Role of the Stack

The stack is used to store temporary information during program execution.

Typical stack usage includes:

- Saving register values
- Storing local variables
- Passing additional function arguments
- Preserving return addresses

Proper stack management ensures reliable execution of nested function calls.

---

## Relationship Between Software and Hardware

When a C program is compiled, the compiler generates assembly instructions that follow the RISC-V ABI.

During execution:

- Function parameters are placed in designated registers.
- The processor executes instructions according to the ABI rules.
- Results are returned using predefined registers.
- Control returns to the calling function.

This standardized process enables efficient communication between software and hardware.

---

## Key Takeaways

- The ABI defines how compiled programs interact with the processor.
- It standardizes register usage, function calls, and stack organization.
- RISC-V uses predefined register conventions for efficient program execution.
- Following the ABI ensures compatibility between applications, libraries, and operating systems.

---

## Summary

This lecture introduced the concept of the **Application Binary Interface (ABI)** and its role in processor architecture. Understanding the ABI is essential for studying assembly programming, function calls, register allocation, and the execution of software on a RISC-V processor.