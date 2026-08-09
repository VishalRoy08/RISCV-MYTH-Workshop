# Day 5 – Introduction to Pipeline Hazards

## Overview

This lecture introduces the transition from a single-cycle processor to a pipelined RISC-V CPU. By dividing instruction execution into multiple stages, the processor can work on several instructions simultaneously, improving overall throughput. The session also highlights the challenges that arise when instructions overlap, particularly hazards that can affect correct program execution.

The concepts covered include:

- CPU pipelining fundamentals
- Instruction overlap
- Pipeline stage organization
- Performance improvement
- Control hazards
- Read-after-write (RAW) hazards
- Pipeline timing dependencies

---

## Objectives

- Understand the motivation behind processor pipelining.
- Learn how instruction execution is divided into multiple stages.
- Explore how pipelining improves processor performance.
- Identify common hazards introduced by overlapping instructions.
- Build a foundation for implementing hazard handling in a pipelined CPU.

---

## Implementation Summary

Instead of completing an instruction within a single clock cycle, the processor distributes its execution across multiple pipeline stages. As one instruction advances to the next stage, following instructions can begin execution, allowing several instructions to be processed concurrently.

While this significantly increases throughput, it also introduces dependencies between instructions. Two major hazards are discussed:

- **Control Hazard** – Branch decisions are resolved only after several pipeline stages, meaning the processor may fetch incorrect instructions before the actual branch outcome is known.

- **Read-After-Write (RAW) Hazard** – An instruction may attempt to read a register before a previous instruction has completed writing its updated value, potentially resulting in incorrect operands.

Understanding these hazards is essential before implementing techniques such as forwarding, stalling, or branch handling in later stages of CPU development.

---

## Pipeline Concept

```text
Instruction 1  →  Stage 1 → Stage 2 → Stage 3
Instruction 2             → Stage 1 → Stage 2 → Stage 3
Instruction 3                        → Stage 1 → Stage 2 → Stage 3
```

Multiple instructions execute simultaneously, each occupying a different stage of the pipeline.

---

## Key Concepts Learned

- Fundamentals of CPU pipelining
- Pipeline stage partitioning
- Instruction-level parallelism
- Throughput improvement
- Control hazards caused by branch instructions
- Read-after-write (RAW) data hazards
- Timing dependencies between instructions
- Pipeline execution analysis

---

## Result

After completing this lecture, a solid understanding of pipelined processor execution is established. The concepts of overlapping instruction execution and pipeline hazards provide the theoretical foundation required for implementing hazard detection and resolution mechanisms in subsequent RISC-V CPU labs.