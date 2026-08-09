# Day 5 – Implementing Register Bypassing for RAW Hazard Resolution

## Overview

This lab introduces register bypassing to address Read After Write (RAW) hazards in the pipelined RISC-V processor. Instead of waiting for a value to be written back into the register file, the processor forwards the most recent ALU result directly to the next instruction whenever a dependency is detected. This enhancement prepares the CPU for efficient back-to-back instruction execution.

## Objectives

- Understand Read After Write (RAW) hazards
- Implement register bypassing (forwarding)
- Detect operand dependencies between consecutive instructions
- Forward ALU results to dependent instructions
- Reduce data dependency latency
- Prepare the datapath for continuous pipelined execution

## Key Concepts Covered

- Read After Write (RAW) hazards
- Register forwarding
- Operand bypass networks
- Hazard detection logic
- ALU input multiplexing
- Register file timing alignment
- Inter-instruction dependencies
- Pipeline performance optimization

## Implementation Highlights

### Read After Write Hazard

A RAW hazard occurs when an instruction requires a register value that has been produced by the immediately preceding instruction but has not yet been written back to the register file.

### Register Bypassing

To eliminate this delay, a forwarding path is introduced from the previous instruction's ALU result directly to the current instruction's ALU input, allowing dependent instructions to use the latest value without waiting for register write-back.

### Operand Selection

The ALU input operands are now selected through multiplexers. Depending on the detected dependency, the processor chooses either:

- The value read from the register file
- The forwarded ALU result from the previous instruction

### Hazard Detection

The forwarding path is enabled whenever:

- The previous instruction writes to a destination register.
- The destination register matches one of the current instruction's source registers.

This comparison allows the processor to automatically resolve data dependencies during execution.

### Register File Timing

The register file timing is adjusted so that architectural register values are read independently of recently generated ALU results, while forwarding supplies newer data whenever required.

## Result

After implementing register bypassing:

- The processor can resolve RAW hazards without waiting for register write-back.
- Dependent instructions receive the correct operand values through forwarding.
- The datapath is prepared for future continuous instruction execution.
- Pipeline efficiency is improved by reducing unnecessary stalls.

## Learning Outcomes

Through this lab, I learned how to:

- Identify Read After Write hazards
- Design a forwarding network for pipelined processors
- Implement hazard detection logic
- Use multiplexers for operand selection
- Improve processor performance through data forwarding
- Prepare a CPU for higher instruction throughput

## Conclusion

This lab introduces one of the most widely used optimization techniques in modern processor design. Register bypassing enables dependent instructions to execute without waiting for register file updates, significantly improving pipeline efficiency and forming the foundation for fully pipelined, high-performance CPU execution.