# Day 4 – Lab 9: Connecting Register File Outputs to ALU Inputs

## Overview

In this lab, I connected the outputs of the register file to the input operands of the Arithmetic Logic Unit (ALU). After reading the source register values, these operands are forwarded directly to the ALU, preparing the processor for instruction execution.

This step establishes the datapath connection between operand retrieval and computation, allowing future arithmetic, logical, comparison, and branch operations to use register values as ALU inputs.

## Objectives

- Connect register file outputs to the ALU
- Forward source operands through the datapath
- Assign meaningful signal names for ALU inputs
- Prepare the execution stage for upcoming ALU operations

## Features Implemented

- Register file to ALU datapath connection
- Source operand forwarding
- ALU input signal assignment
- Clean datapath organization
- Execution-stage operand preparation

## Key Concepts Learned

### Operand Forwarding

The values read from the register file are directly forwarded to the ALU, eliminating unnecessary intermediate logic and enabling efficient data flow.

### ALU Input Preparation

The two source operands become the primary inputs for the ALU, where arithmetic, logical, and comparison operations will be performed.

### Datapath Connectivity

Connecting functional blocks is an essential part of processor design. This lab demonstrates how data flows seamlessly from one hardware component to the next.

### Semantic Signal Naming

Using descriptive signal names improves code readability and makes the processor datapath easier to understand, debug, and maintain.

## Datapath Flow

```text
Instruction
      │
      ▼
Decode Register Fields
      │
      ▼
Register File Read
      │
      ▼
Source Operand 1    Source Operand 2
        │                 │
        └───────┬─────────┘
                ▼
           ALU Input Operands
                │
                ▼
        Ready for Execution
```

## Hardware Insight

A processor's datapath is built by connecting functional units together. By forwarding register values directly to the ALU, the CPU establishes the data path required for instruction execution while keeping the hardware simple and efficient.

## Skills Gained

- Datapath integration
- Register file interfacing
- Operand forwarding
- ALU input preparation
- Signal connectivity
- Hardware data flow
- Processor execution pipeline
- RTL datapath design

## Outcome

After completing this lab, I successfully connected the register file outputs to the ALU input operands. The processor can now supply register values directly to the execution unit, completing the operand fetch path and preparing the CPU for implementing arithmetic and logical instruction execution.