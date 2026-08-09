# Day 5 – Introducing Load Instructions and Load Hazard Handling

## Overview

This lab introduces load instruction support to the pipelined RISC-V processor and explores the challenges associated with memory access latency. Unlike ALU operations, load instructions require additional time to retrieve data from memory, introducing new pipeline hazards. To maintain correct execution, the processor implements load shadow handling and program counter redirection.

## Objectives

- Introduce load instruction support
- Generate memory addresses for load/store operations
- Understand memory access latency
- Handle load-use hazards
- Implement load shadow invalidation
- Redirect program execution after load operations
- Prepare the pipeline for memory access

## Key Concepts Covered

- Load and store instructions
- Data memory access
- Address generation
- Load latency
- Load-use hazards
- Load shadow handling
- Pipeline invalidation
- Instruction replay
- Program Counter (PC) redirection

## Implementation Highlights

### Memory Address Generation

The effective address for load and store instructions is calculated by adding the base register value to the decoded immediate offset. This address is then used to access data memory.

### Memory Access Latency

Unlike ALU operations that produce results within the execution stage, memory requires additional cycles before returning valid data. This delay introduces a dependency between the load instruction and subsequent instructions.

### Load Shadow

To prevent incorrect execution, the processor introduces a load shadow. Instructions immediately following a load are temporarily invalidated, allowing sufficient time for memory access to complete before dependent instructions continue execution.

### Program Counter Redirection

Once a load instruction is detected, the Program Counter is redirected to replay the correct instruction sequence after the memory operation completes. This ensures that instructions affected by the load latency are executed with the correct operand values.

### Pipeline Control

The processor uses pipeline control logic to invalidate temporary instructions and preserve architectural correctness while waiting for memory data to become available.

## Result

After implementing the load control logic:

- The processor correctly computes memory addresses for load operations.
- Load latency is accounted for within the pipeline.
- Load shadow instructions are safely invalidated.
- Program execution resumes from the correct instruction after memory access.
- The CPU is prepared for full load instruction support in subsequent labs.

## Learning Outcomes

Through this lab, I learned how to:

- Generate effective addresses for load and store instructions
- Understand the impact of memory latency on pipeline execution
- Handle load-use hazards
- Implement load shadow invalidation
- Redirect the Program Counter during memory operations
- Design pipeline control logic for memory access

## Conclusion

This lab introduces the first memory-related pipeline hazard in the RISC-V processor. By incorporating load shadow handling and PC redirection, the processor maintains correct execution despite memory latency, providing the foundation for full load and store instruction support in later stages of the CPU implementation.