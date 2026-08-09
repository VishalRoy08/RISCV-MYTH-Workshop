# Day 4 – Lab 10: ALU Implementation for ADD and ADDI

## Overview

In this lab, I implemented the first execution logic of the RISC-V processor by developing the Arithmetic Logic Unit (ALU) for the **ADD** and **ADDI** instructions. Using the decoded instruction signals, the ALU selects the appropriate operands and generates the computation result.

This marks the transition from operand retrieval to actual instruction execution, enabling the processor to perform arithmetic operations on register values and immediate operands.

## Objectives

- Implement ALU execution for ADD and ADDI instructions
- Generate arithmetic results based on decoded instruction signals
- Select ALU operations using conditional logic
- Connect register operands and immediate values to the execution unit
- Prepare the processor for additional ALU operations

## Features Implemented

- ADD instruction execution
- ADDI instruction execution
- ALU result generation
- Operand selection based on instruction type
- Conditional ALU operation selection
- Execution-stage datapath integration

## Key Concepts Learned

### ALU Operation Selection

The ALU performs different computations depending on the decoded instruction. Conditional logic selects the appropriate result for each supported instruction.

### ADD Instruction

The **ADD** instruction performs register-to-register arithmetic by adding the values stored in two source registers.

```text
Result = Source1 + Source2
```

### ADDI Instruction

The **ADDI** instruction performs arithmetic using one register operand and an immediate value extracted during instruction decoding.

```text
Result = Source1 + Immediate
```

### Parallel Computation Concept

Although only one result is selected, multiple computations can conceptually exist in parallel, with the final output chosen based on the active instruction.

### Branch Instructions

Certain instructions, such as **BLT**, influence program flow rather than producing a destination register value. As a result, they do not require an ALU writeback result at this stage.

## Execution Datapath

```text
Instruction
      │
      ▼
Instruction Decode
      │
      ▼
Read Source Operands
      │
      ▼
Select ALU Operation
      │
      ▼
Perform Computation
      │
      ▼
Generate ALU Result
```

## Hardware Insight

The ALU serves as the processor's execution engine, transforming decoded instructions and operand values into computation results. By selecting operations according to instruction type, the ALU forms the core of the processor's execution stage and provides results that will later be written back to the register file.

## Skills Gained

- ALU implementation
- Arithmetic instruction execution
- ADD and ADDI operation support
- Operand selection
- Conditional computation logic
- Execution-stage datapath design
- ALU result generation
- Processor execution flow

## Outcome

After completing this lab, I successfully implemented the ALU support for **ADD** and **ADDI** instructions. The processor can now execute its first arithmetic operations by combining register operands and immediate values, establishing the foundation for supporting additional arithmetic, logical, and branch instructions.