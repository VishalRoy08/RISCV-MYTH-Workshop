# Day 5 – Handling Invalid Cycles in a 3-Cycle Pipeline

## Overview

This lab extends the pipelined RISC-V processor by introducing instruction validity management. Instead of treating every pipeline slot as an active instruction, the processor now distinguishes between valid instructions and intentional pipeline bubbles. This ensures that only legitimate instructions update the processor state while invalid cycles are safely ignored.

## Objectives

- Implement a 3-cycle instruction pipeline
- Generate and propagate valid signals
- Prevent invalid instructions from modifying architectural state
- Align branch and register file timing with the deeper pipeline
- Maintain correct program execution despite pipeline bubbles

## Key Concepts Covered

- Three-cycle instruction cadence
- Pipeline valid signal generation
- Invalid cycle suppression
- Register file write protection
- Valid branch control
- Multi-stage timing alignment
- Pipeline bubble handling
- Inter-stage synchronization

## Implementation Highlights

### Pipeline Valid Signal

A periodic valid signal is generated so that only every third pipeline slot carries a real instruction. The remaining slots behave as pipeline bubbles.

### Program Counter Timing

The PC update logic is modified to account for the increased pipeline depth. Branch decisions and sequential execution now reference values from earlier pipeline stages to maintain correct instruction flow.

### Branch Protection

Branch redirection occurs only when the current instruction is valid. This prevents invalid pipeline slots from accidentally altering the execution path.

### Register File Protection

Write-back operations are gated by the valid signal, ensuring that invalid instructions never modify processor registers.

### Pipeline Stage Organization

The processor timing is organized across four stages:

| Stage | Operation |
|--------|-----------|
| @0 | Program Counter Generation |
| @1 | Instruction Fetch & Decode |
| @2 | Register File Read |
| @3 | Execute & Register Write |

## Result

After integrating validity control:

- The processor correctly executes the looping test program.
- Register updates occur only during valid instruction cycles.
- Branches are resolved with proper timing.
- Invalid pipeline slots no longer affect architectural state.
- The simulation completes successfully with the expected result.

## Learning Outcomes

By completing this lab, I gained practical experience with:

- Designing validity-aware pipelines
- Managing instruction bubbles
- Protecting architectural state during invalid cycles
- Synchronizing pipeline stages
- Handling branch timing in deeper pipelines
- Implementing a simple hazard mitigation strategy

## Conclusion

This lab represents an important step from a basic pipelined processor toward a more realistic CPU design. Introducing validity tracking allows the processor to safely accommodate deeper pipelines while preserving correct execution, laying the groundwork for future enhancements such as forwarding and advanced hazard handling.