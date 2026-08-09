# Day 4 – Lab 11: Register File Write

## Overview

In this lab, I completed the register file integration by implementing the writeback stage of the RISC-V processor. After the ALU generates a result, the processor determines whether the value should be written back to the register file and identifies the destination register.

Special handling is also implemented for the **x0** register, ensuring it always retains its constant value of zero as defined by the RISC-V ISA.

## Objectives

- Connect the ALU output to the register file write interface
- Generate the register write enable signal
- Select the destination register using the decoded `rd` field
- Prevent writes to the x0 register
- Complete the processor's read–execute–writeback datapath

## Features Implemented

- Register file write interface
- Write enable generation
- Destination register selection
- ALU result writeback
- x0 write protection
- Architectural state update

## Key Concepts Learned

### Register Writeback

After instruction execution, the ALU result is forwarded to the register file so that future instructions can use the newly computed value.

### Destination Register

The decoded **`rd`** field specifies which architectural register will receive the computed result.

### Write Enable Control

A register write is performed only when the current instruction produces a valid destination register. This prevents unnecessary or incorrect register updates.

### x0 Register Protection

The RISC-V ISA defines **x0** as a constant zero register. Any attempt to write to this register must be ignored, preserving its fixed value throughout program execution.

### Architectural State Update

Writing results back to the register file updates the processor's architectural state, allowing subsequent instructions to operate on newly generated values.

## Writeback Flow

```text
Instruction
      │
      ▼
Instruction Decode
      │
      ▼
Execute in ALU
      │
      ▼
Generate Result
      │
      ▼
Check Write Enable
      │
      ▼
Write Result to rd
      │
      ▼
Updated Register File
```

## Hardware Insight

The writeback stage completes the instruction execution cycle by storing computation results in the architectural register file. Proper write control and x0 protection ensure the processor remains compliant with the RISC-V ISA while maintaining correct architectural state.

## Skills Gained

- Register file writeback
- Write enable control
- Destination register handling
- ALU result integration
- Architectural state management
- x0 register protection
- CPU writeback stage
- Datapath completion

## Outcome

After completing this lab, I successfully implemented the register file writeback logic for the RISC-V processor. The CPU can now read operands, execute arithmetic operations, and store results back into architectural registers while correctly preventing writes to the immutable **x0** register.