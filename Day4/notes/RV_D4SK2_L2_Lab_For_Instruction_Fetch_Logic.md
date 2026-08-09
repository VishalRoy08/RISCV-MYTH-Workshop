# Day 4 – Instruction Fetch Logic

## Overview

This project extends the RISC-V processor by implementing the Instruction Fetch (IF) stage. Building upon the previously developed Program Counter, the processor is now capable of retrieving machine instructions from instruction memory using the current PC value.

The design connects the CPU to the provided instruction memory interface, allowing the processor to fetch instructions sequentially and prepare them for later decoding and execution.

---

## Highlights

- Instruction memory integration
- Instruction fetch stage implementation
- Program Counter driven memory access
- Read enable control for instruction memory
- Word-aligned instruction addressing
- Byte-to-word address conversion
- CPU visualization support
- Fetch path verification using Makerchip

---

## Key Concepts

- Instruction Fetch (IF)
- Instruction Memory (IMEM)
- Read enable interface
- Address generation
- Word-aligned memory access
- Byte-addressed Program Counter
- Instruction retrieval
- Memory interface connections
- CPU fetch datapath

---

## Project Description

This lab connects the Program Counter to the instruction memory, enabling the processor to fetch executable instructions. Since RISC-V instructions occupy 32 bits (4 bytes), the Program Counter advances in byte addresses while the instruction memory is indexed using word addresses.

To achieve this, the two least significant bits of the Program Counter are ignored, ensuring every instruction fetch occurs on a valid 32-bit boundary. The instruction memory returns the corresponding instruction, completing the fetch stage of the processor.

Although the fetched instruction is not yet decoded at this stage, the processor now has a complete instruction retrieval mechanism that forms the starting point of the execution pipeline.

---

## Learning Outcomes

After completing this project, the following concepts are understood:

- How instruction memory interfaces with the CPU
- Program Counter based instruction retrieval
- Read enable operation in instruction memory
- Word-aligned instruction addressing
- Byte-to-word address conversion
- Instruction fetch datapath implementation
- Memory interface debugging
- Visualization of instruction flow in Makerchip

---

## Technologies Used

- TL-Verilog
- Makerchip IDE
- RISC-V ISA
- Instruction Memory (IMEM)
- Digital Logic Design

---

## Conclusion

This project implements the Instruction Fetch stage of the RISC-V processor, enabling the CPU to retrieve instructions directly from instruction memory. With instruction sequencing and fetching now operational, the processor is ready for the next stage of development, where fetched instructions will be decoded and executed.