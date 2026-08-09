# Day 5 – Branch Hazard Resolution and Continuous Pipeline Execution

## Overview

This lab enhances the pipelined RISC-V processor by replacing the fixed three-cycle execution pattern with continuous instruction execution. To maintain correct program flow, the processor introduces dynamic validity control, branch flushing, and register forwarding. These improvements allow the pipeline to execute instructions almost every cycle while correctly handling control and data hazards.

## Objectives

- Enable continuous instruction execution
- Resolve branch hazards using pipeline flushing
- Implement dynamic valid signal generation
- Support speculative instruction fetch
- Integrate register bypassing for dependent instructions
- Maintain correct program execution during branches

## Key Concepts Covered

- Continuous pipelined execution
- Control hazards
- Speculative execution
- Branch flushing
- Dynamic valid signal generation
- Register forwarding
- Branch penalty
- Pipeline recovery
- Branch shadow instructions

## Implementation Highlights

### Continuous Instruction Fetch

The processor now updates the Program Counter every cycle, allowing instructions to enter the pipeline continuously instead of waiting for fixed execution intervals. This significantly improves instruction throughput.

### Dynamic Valid Signal

Instead of generating valid instructions periodically, validity is now determined dynamically based on branch activity. Instructions that belong to an incorrect execution path are automatically marked invalid and prevented from affecting the processor state.

### Branch Hazard Handling

The processor initially continues fetching sequential instructions while a branch decision is being evaluated. If the branch is taken, incorrectly fetched instructions are flushed from the pipeline, and execution resumes from the correct branch target. This introduces a small branch penalty while ensuring correct program execution.

### Register Forwarding

With instructions executing back-to-back, dependent instructions can no longer wait for register write-back. Operand forwarding allows recently computed ALU results to be supplied directly to the next instruction, eliminating Read After Write (RAW) hazards.

### Pipeline Organization

The processor is organized into four execution stages:

| Stage | Function |
|--------|----------|
| @0 | Program Counter Generation |
| @1 | Instruction Fetch & Decode |
| @2 | Register File Read |
| @3 | Execute, Branch Resolution & Register Write |

## Result

After implementing these enhancements:

- The processor executes instructions nearly every cycle.
- Branches are resolved correctly through pipeline flushing.
- Incorrect branch-path instructions are discarded safely.
- Register forwarding resolves data dependencies efficiently.
- The test program completes successfully with the expected result (`x10 = 45`).

## Learning Outcomes

Through this lab, I learned how to:

- Handle control hazards in a pipelined processor
- Implement speculative instruction execution
- Flush invalid instructions after taken branches
- Generate dynamic valid signals
- Integrate register forwarding for dependent instructions
- Improve processor throughput while maintaining correct execution

## Conclusion

This lab transforms the processor into a significantly more efficient pipelined design. By combining speculative execution, branch recovery, dynamic validity control, and register forwarding, the CPU achieves near continuous instruction execution while correctly handling both control and data hazards.