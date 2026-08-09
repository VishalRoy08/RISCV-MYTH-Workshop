# Day 5 – Pipeline Logic Redistribution

## Overview

This lab focuses on reorganizing the RISC-V CPU into a well-structured three-stage execution pipeline. Rather than adding new processor features, the objective is to distribute existing logic across appropriate pipeline stages, improving readability, timing organization, and overall design clarity while maintaining correct functionality.

## Objectives

- Organize CPU logic into dedicated pipeline stages
- Improve datapath readability and maintainability
- Align register file operations with pipeline timing
- Ensure correct inter-stage data dependencies
- Preserve processor functionality after logic redistribution

## Pipeline Organization

The processor logic is partitioned across four pipeline stages:

| Stage | Function |
|--------|----------|
| @0 | Program Counter Generation |
| @1 | Instruction Fetch & Decode |
| @2 | Register File Read |
| @3 | Execute & Register Write |

This structured arrangement separates each major CPU operation into its own stage, resulting in a cleaner and easier-to-understand datapath.

## Implementation Highlights

### Logic Redistribution

Previously implemented logic is moved into its appropriate pipeline stage. This improves the overall organization of the processor without changing its functional behavior.

### Register File Timing

The register file read and write operations are aligned with the updated pipeline structure, ensuring operands are available at the correct execution stage.

### Dependency Alignment

With one valid instruction entering the pipeline every three cycles, register dependencies naturally align with the pipeline timing. Since intermediate pipeline slots are invalid, subsequent instructions do not attempt to read values before they are written, effectively avoiding read-after-write conflicts.

### Improved Pipeline Structure

Separating fetch, decode, register access, and execution into dedicated stages makes the processor easier to debug, extend, and verify while preparing the design for more advanced pipeline features.

## Result

After redistributing the CPU logic:

- The processor continues to execute programs correctly.
- Pipeline stages become clearly organized.
- Register file timing aligns with instruction flow.
- Inter-stage dependencies are maintained without introducing hazards.
- The overall datapath becomes cleaner and easier to understand.

## Learning Outcomes

Through this lab, I learned how to:

- Partition processor logic across multiple pipeline stages
- Organize datapath components for improved readability
- Align register file operations with pipeline execution
- Understand timing relationships between pipeline stages
- Build a more structured pipelined CPU design

## Conclusion

This lab emphasizes proper pipeline organization rather than introducing new functionality. By distributing logic into dedicated execution stages, the processor becomes more modular, maintainable, and easier to scale for future enhancements while continuing to operate correctly.