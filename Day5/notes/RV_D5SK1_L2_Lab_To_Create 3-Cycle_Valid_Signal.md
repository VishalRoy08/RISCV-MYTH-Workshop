# Day 5 – Cycle Valid Signal

## Overview

This lecture introduces a simple pipelining strategy for the RISC-V processor by controlling when new instructions are allowed to enter the pipeline. Rather than processing an instruction every clock cycle, execution is intentionally spaced apart using a periodic valid signal. This approach eliminates timing conflicts without requiring complex hazard resolution hardware.

The concepts covered include:

- Pipeline timing adjustments
- Instruction spacing
- Valid signal generation
- Three-cycle execution cadence
- Start pulse creation
- Pipeline enable logic
- Basic hazard avoidance

---

## Objectives

- Understand why naïve pipeline partitioning introduces timing issues.
- Learn how instruction spacing removes pipeline hazards.
- Generate a periodic valid signal to control instruction flow.
- Prevent data and control hazards without forwarding logic.
- Establish a simple functional pipeline for the RISC-V processor.

---

## Implementation Summary

After dividing the processor into pipeline stages, instructions begin to overlap in execution. This overlap creates dependencies that cannot be satisfied with the existing datapath timing.

To simplify the design, the processor is configured to accept a new instruction only once every three clock cycles. A periodic **valid** signal controls when an instruction is allowed to progress through the pipeline, while intermediate cycles remain inactive.

A **start pulse** is generated immediately after reset is released, initiating the valid signal sequence. The valid pulse is then propagated through the pipeline at fixed intervals, ensuring that instructions remain sufficiently separated to avoid timing conflicts.

This strategy removes both branch timing issues and register read-after-write hazards without introducing forwarding or pipeline stall logic.

---

## Execution Flow

```text
Start Pulse
      ↓
Generate Valid Signal
      ↓
Execute Instruction
      ↓
Wait Two Cycles
      ↓
Accept Next Instruction
```

---

## Key Concepts Learned

- Pipeline timing adjustment
- Three-cycle instruction spacing
- Valid signal generation
- Pipeline enable control
- Start pulse generation
- Hazard avoidance through instruction spacing
- Basic control hazard mitigation
- Read-after-write (RAW) hazard prevention
- Pipeline timing stabilization

---

## Result

After completing this lecture, the processor operates using a controlled three-cycle instruction cadence. Although this approach reduces execution throughput, it provides a straightforward method for avoiding common pipeline hazards and serves as a foundation for implementing more efficient hazard-handling techniques in later stages of the RISC-V CPU design.