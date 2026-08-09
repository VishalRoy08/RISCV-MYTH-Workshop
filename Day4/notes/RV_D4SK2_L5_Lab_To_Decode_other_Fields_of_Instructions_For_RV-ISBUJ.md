# Day 4 – Lab 5: Decoding Remaining Instruction Fields for RV-ISBUJ

## Overview

In this lab, I completed the instruction decode stage by extracting the remaining fields required for instruction execution. Since RISC-V places most instruction fields at fixed bit positions across different instruction formats, the decoder can directly obtain register addresses, function codes, and opcode information using simple bit slicing.

This stage provides the information required by later CPU components such as the register file, ALU, and control logic.

## Objectives

- Extract register fields from the instruction
- Decode opcode, funct3, and funct7 fields
- Utilize fixed field positions defined by the RISC-V ISA
- Build the complete decode datapath
- Prepare instruction fields for execution logic

## Features Implemented

- Opcode extraction
- Destination register (`rd`) decoding
- Source register 1 (`rs1`) decoding
- Source register 2 (`rs2`) decoding
- `funct3` field extraction
- `funct7` field extraction
- Direct bit slicing without instruction-type dependent logic

## Key Concepts Learned

### Fixed Instruction Fields

Unlike immediate values, register fields and function codes occupy the same bit positions across multiple RISC-V instruction formats. This simplifies hardware implementation.

### Register Address Extraction

The decoder identifies the source and destination register addresses that will be used during register file read and write operations.

### Function Fields

The `funct3` and `funct7` fields provide additional information that distinguishes different operations sharing the same opcode.

### Opcode Identification

The opcode determines the instruction category and guides the processor in selecting the appropriate execution path.

### Decode Datapath

After fetching an instruction, the processor extracts all required fields before generating control signals for execution.

## Instruction Decode Flow

```text
Fetched Instruction
        │
        ▼
Extract Opcode
Extract rd
Extract rs1
Extract rs2
Extract funct3
Extract funct7
        │
        ▼
Generate Control Signals
        │
        ▼
Instruction Execution
```

## Hardware Insight

The RISC-V ISA simplifies processor implementation by keeping most instruction fields at fixed locations. This allows the decode stage to rely on direct wiring instead of complex conditional logic, reducing hardware complexity and improving timing.

## Skills Gained

- Instruction field extraction
- Register address decoding
- Opcode decoding
- Function field extraction
- Bit slicing techniques
- Decode datapath implementation
- ISA-aware hardware design
- Combinational decoding

## Outcome

After completing this lab, I successfully implemented the remaining instruction field extraction logic for the RISC-V processor. The decode stage can now provide register addresses, function codes, and opcode information required by subsequent execution stages, completing the processor's structural instruction decoder.