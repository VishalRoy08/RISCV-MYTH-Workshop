# Day 1 – Session 5: RISC-V GCC Compilation and Disassembly

## Introduction

This session demonstrates how a C program is compiled for the **RISC-V architecture** using the GNU toolchain and how the generated executable can be disassembled to study the corresponding assembly instructions.

---

## Compilation Flow

```text
C Source Code
      ↓
RISC-V GCC Compiler
      ↓
Executable File
      ↓
Disassembly
      ↓
RISC-V Assembly Code
```

---

## RISC-V GCC Compiler

The workshop uses the **RISC-V GCC cross-compiler**:

```bash
riscv64-unknown-elf-gcc
```

This compiler generates executable files compatible with the RISC-V ISA.

---

## Why Disassembly?

Disassembly converts machine code into readable assembly instructions, allowing us to:

- Examine generated instructions
- Understand compiler optimizations
- Analyze loops and branch operations
- Relate high-level code to processor execution

---

## Key Takeaways

- Learned how to compile a C program for the RISC-V architecture.
- Understood the purpose of compiler options and optimization levels.
- Explored the generated assembly using disassembly tools.
- Observed how C language constructs are translated into RISC-V instructions.

---

## Summary

This lecture bridges the gap between C programming and RISC-V assembly by demonstrating the complete compilation and disassembly process. It provides the foundation for analyzing processor instructions and understanding how software is executed by hardware.