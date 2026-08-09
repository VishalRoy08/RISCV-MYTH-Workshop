# Day 1 – Session 6: Spike Simulation and Debugging

## Introduction

This session introduces **Spike**, the official RISC-V ISA simulator, and demonstrates how compiled RISC-V programs can be executed and debugged at the instruction level.

---

## Execution Flow

```text
C Program
      ↓
RISC-V GCC Compiler
      ↓
RISC-V Executable
      ↓
Spike Simulator
      ↓
Program Execution
```

---

## What is Spike?

Spike is a RISC-V simulator used to:

- Execute RISC-V binaries
- Verify instruction execution
- Inspect registers and memory
- Debug programs step by step

---

## Debugging Features

Spike's debug mode allows users to:

- Execute one instruction at a time
- Monitor register values
- Track the Program Counter (PC)
- Analyze loops and branch instructions

This helps in understanding how a processor executes instructions internally.

---

## Key Takeaways

- Learned how to run RISC-V executables using Spike.
- Explored instruction-level debugging.
- Observed register and Program Counter updates during execution.
- Connected assembly instructions with processor behavior.

---

## Summary

Spike provides a practical way to study RISC-V program execution without physical hardware. It is an essential tool for debugging, verifying compiled code, and understanding how software is executed by a RISC-V processor.