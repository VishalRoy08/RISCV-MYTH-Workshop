# Day 4 – Lab 8: Register File Read (Part 1)

## Overview

In this lab, I implemented the register file read stage of the RISC-V processor. After decoding the instruction fields, the CPU uses the source register addresses to retrieve operand values from the register file. These operands are then forwarded to the execution stage for arithmetic, logical, and branch operations.

The register file provided by the MakerChip shell supports two simultaneous read ports and one write port, making it suitable for executing most RISC-V instructions.

## Objectives

- Interface the CPU with the register file
- Read source operands using decoded register addresses
- Implement read enable signals
- Retrieve operand values for instruction execution
- Connect the decode stage to the execution datapath

## Features Implemented

- Register file interface integration
- Dual-port register reading
- Read enable signal generation
- Source register (`rs1` and `rs2`) addressing
- Operand fetch for instruction execution
- Support for initialized register values during simulation

## Key Concepts Learned

### Register File Architecture

The register file serves as the processor's primary storage for architectural registers. It allows instructions to access previously stored values during execution.

### Dual Read Ports

Most RISC-V instructions require two source operands. Two independent read ports allow both operands to be fetched within the same clock cycle.

### Read Enable Signals

Read operations are enabled only when the instruction requires valid source operands, avoiding unnecessary accesses.

### Operand Fetch

Using the decoded `rs1` and `rs2` fields, the processor retrieves the corresponding register contents and forwards them to the execution stage.

### Simulation-Friendly Initialization

Registers are initialized with identifiable values, making it easier to verify correct register addressing and operand retrieval during simulation.

## Register Read Flow

```text
Fetched Instruction
        │
        ▼
Decode rs1 and rs2
        │
        ▼
Generate Read Enable Signals
        │
        ▼
Register File Read
        │
        ▼
Source Operand 1    Source Operand 2
        │                  │
        └──────────┬───────┘
                   ▼
             Execution Stage
```

## Hardware Insight

The register file forms the processor's working storage, supplying operands for nearly every instruction. Its dual-read architecture enables efficient execution by allowing two operands to be accessed simultaneously, reducing execution latency and supporting single-cycle operand retrieval.

## Skills Gained

- Register file interfacing
- Source register addressing
- Dual-port memory access
- Operand retrieval
- Read enable control
- Architectural register usage
- Datapath integration
- CPU operand fetch implementation

## Outcome

After completing this lab, I successfully integrated the register file read stage into the RISC-V CPU. The processor can now retrieve operand values using decoded register addresses, providing the necessary inputs for subsequent execution units such as the ALU and branch logic.