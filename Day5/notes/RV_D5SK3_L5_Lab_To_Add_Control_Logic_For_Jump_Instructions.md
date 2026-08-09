# Day 5 – Adding Control Logic for Jump Instructions

## 64. Lab to Add Control Logic for Jump Instructions

### Overview

This lab extends the RISC-V CPU by adding support for unconditional jump instructions. Building upon the existing branch control infrastructure, the processor is enhanced to execute both **JAL (Jump and Link)** and **JALR (Jump and Link Register)** instructions, enabling function calls, returns, and unconditional control transfers.

The lab focuses on:

- JAL instruction support
- JALR instruction support
- unconditional control flow
- jump target computation
- program counter (PC) redirection
- control hazard handling
- jump shadow cycles
- register-relative jump addressing

With these additions, the processor can execute both PC-relative and register-relative jumps while maintaining correct pipeline execution.

---

## Supporting Jump Instructions

Unlike conditional branches, jump instructions always redirect program execution.

Two jump instructions are implemented:

- **JAL (Jump and Link)** – jumps to a PC-relative target.
- **JALR (Jump and Link Register)** – jumps to an address computed from a register and an immediate offset.

These instructions reuse much of the existing branch-control hardware while introducing additional logic for register-based target computation.

---

## JALR Instruction Decode

A dedicated decode signal is added for identifying **JALR** instructions.

This allows the control logic to distinguish register-relative jumps from other instruction types and activate the appropriate datapath.

The existing JAL decode continues to use the previously implemented instruction-type decoding.

---

## Jump Target Computation

The processor computes jump destinations differently depending on the instruction.

### JAL

The target address is calculated relative to the current program counter.

```text
Target = PC + Immediate
```

### JALR

The destination is computed using a source register together with an immediate offset.

```text
Target = RS1 + Immediate
```

The computation uses the forwarded source operand after bypass logic, ensuring that recently produced register values are available even when data hazards exist.

---

## Pipeline Validity Handling

Like branches, jump instructions introduce control hazards because subsequent instructions may already have entered the pipeline before the jump target is known.

To preserve correctness, the processor inserts temporary invalid pipeline slots following jump instructions.

These jump shadow cycles:

- invalidate incorrectly fetched instructions
- prevent execution along the wrong path
- allow the pipeline to redirect to the correct destination

This mechanism extends the validity logic previously developed for branches and loads.

---

## PC Redirection

### JAL Redirection

Since JAL always performs an unconditional jump, it is integrated directly into the existing branch-redirection logic.

This allows the processor to reuse:

- branch target computation
- pipeline flush logic
- PC update mechanism

without requiring separate control hardware.

### JALR Redirection

JALR requires its own PC update path because its destination is based on a register rather than the current program counter.

The PC selection logic is therefore extended to choose between:

- sequential execution
- branch targets
- JAL targets
- JALR targets

depending on the decoded instruction.

---

## Pipeline Flow

The jump execution sequence becomes:

```text
Jump Instruction
        ↓
Instruction Decode
        ↓
Target Address Calculation
        ↓
Pipeline Shadow
        ↓
PC Redirection
        ↓
Instruction Fetch
```

This ensures that execution resumes from the correct destination after the pipeline has been safely redirected.

---

## Hardware Perspective

Jump instructions provide unconditional changes to program flow and are essential for implementing function calls, loops, and returns.

The processor supports two forms of jump addressing:

```text
JAL:
PC ← PC + Immediate

JALR:
PC ← RS1 + Immediate
```

Although no condition evaluation is required, both instructions introduce control hazards that must be handled through pipeline invalidation and controlled PC redirection.

---

## MakerChip Implementation

[Click Here To Open the implementation in Makerchip](https://makerchip.com/v132/ide/~0ADf9hjY/p-0Y6hDy)

---

## Key Learning Outcomes

After completing this lab, you will understand:

- JAL instruction execution
- JALR instruction execution
- unconditional program control
- PC-relative jump computation
- register-relative jump computation
- control hazard handling
- jump shadow cycles
- pipeline flushing
- program counter redirection
- integration of jump logic into a pipelined CPU

This lab completes support for unconditional jump instructions, enabling the processor to execute a much broader range of RV32I programs involving function calls and dynamic control flow.

---

## Notes

By integrating JAL and JALR into the processor, the CPU now supports both conditional and unconditional control-flow instructions. The existing branch infrastructure is effectively reused for jump handling, while additional logic enables register-relative target computation for JALR. Together, these enhancements provide the processor with the flexibility required for implementing subroutines, function calls, and more complex program execution patterns.