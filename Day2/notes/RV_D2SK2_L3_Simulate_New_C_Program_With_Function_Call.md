# Day 2 – Session 7: Simulating a C Program with an Assembly Function

## Overview

This session demonstrates the complete workflow of integrating a **C program** with a **RISC-V assembly function**. The program is compiled, executed on the Spike simulator, and finally examined through disassembly to understand how the generated instructions correspond to the source code.

---

## Workflow

The overall development process is:

```text
C Source + Assembly Source
           │
           ▼
RISC-V GCC Compilation
           │
           ▼
Executable File
           │
           ▼
Spike Simulation
           │
           ▼
Disassembly Analysis
```

---

## Source Files

The example uses two source files:

- **`1to9_custom.c`** – Contains the main program and function call.
- **`load.S`** – Implements the summation logic in RISC-V assembly.

The `cat` command is used to display the contents of these files before compilation.

---

## Compilation

The C and assembly files are compiled together using the **RISC-V GCC cross-compiler**.

During compilation:

- The C compiler and assembler generate object code.
- The linker combines both files into a single executable.
- The generated binary follows the RV64I ISA and ABI conventions.

---

## Program Execution

The compiled executable is run using the **Spike RISC-V simulator**.

During execution:

- The C program passes arguments to the assembly function.
- The assembly routine computes the sum.
- The result is returned through register `a0`.
- The C program prints the final output.

This verifies that the interaction between C and assembly works correctly.

---

## Disassembly

The executable is then disassembled to inspect the generated machine instructions.

Disassembly helps to:

- View the translated RISC-V instructions.
- Locate the assembly function inside the executable.
- Observe branch instructions and function calls.
- Understand how the compiler organizes executable code.

---

## ABI in Action

The example reinforces the practical use of the Application Binary Interface:

- Function arguments are passed through ABI registers.
- The assembly routine performs all calculations.
- The return value is placed in `a0`.
- Control returns to the calling C program after execution.

---

## Key Takeaways

- C and assembly source files can be compiled into a single executable.
- Spike can be used to execute and verify RISC-V programs.
- Disassembly provides insight into compiler-generated instructions.
- ABI conventions enable reliable communication between C and assembly.
- The complete software flow—from source code to instruction execution—can be observed using the RISC-V toolchain.

---

## Summary

This lecture combined the concepts learned in previous sessions into a complete hands-on example. By compiling, simulating, and disassembling a mixed C/Assembly program, it demonstrated how high-level code interacts with low-level instructions while following the RISC-V ABI and ISA specifications.