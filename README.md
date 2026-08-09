# RISC-V MYTH Workshop

**Microprocessor for You in Thirty Hours (MYTH)** — a five-day NASSCOM/VSD RISC-V workshop covering the RISC-V ISA, the GNU toolchain, ABI-level programming, and hands-on TL-Verilog design culminating in a fully pipelined RV32I CPU core.

![RISC-V](https://img.shields.io/badge/ISA-RISC--V-blue)
![TL-Verilog](https://img.shields.io/badge/HDL-TL--Verilog-orange)
![Status](https://img.shields.io/badge/status-completed-brightgreen)

---

## About

This repository documents my work through the RISC-V MYTH Workshop, organized by Kunal Ghosh (VSD) under NASSCOM. The program takes a "silicon to software" approach: starting from the RISC-V instruction set architecture and application binary interface, and building up — lab by lab — to a working pipelined RV32I CPU core designed in TL-Verilog on the Makerchip IDE.

Each day's folder contains notes, lab exercises, and supporting screenshots/waveforms captured while completing the coursework.

## Quick Navigation

- [Day 1 — RISC-V ISA & GNU Toolchain](./Day1)
- [Day 2 — ABI & Basic Verification Flow](./Day2)
- [Day 3 — TL-Verilog & Makerchip Digital Logic](./Day3)
- [Day 4 — Single-Cycle RISC-V CPU Micro-architecture](./Day4)
- [Day 5 — Pipelined RISC-V CPU Micro-architecture](./Day5)

## Repository Structure

```
RISCV-MYTH-Workshop/
├── Day1/     RISC-V ISA fundamentals & GNU toolchain
├── Day2/     Application Binary Interface (ABI) & verification flow
├── Day3/     Combinational, sequential & pipelined logic in TL-Verilog
├── Day4/     Single-cycle RISC-V CPU micro-architecture
├── Day5/     Pipelined RISC-V CPU, hazard handling & memory ops
├── images/   Diagrams, waveforms, and lab screenshots
├── src/      RTL sources for the CPU core
└── README.md
```

## Workshop Contents

### Day 1 — Introduction to RISC-V ISA and the GNU Toolchain
- RISC-V instruction set basics and the path from applications to hardware
- Compiling and disassembling C programs with the RISC-V GCC toolchain
- Functional simulation and debugging using Spike
- Signed and unsigned integer number representation

### Day 2 — ABI and Basic Verification Flow
- Introduction to the Application Binary Interface and register-ABI name mapping
- Memory allocation, load/store, and add instruction semantics
- Writing and invoking assembly function calls from C
- Verifying a RISC-V core using Icarus Verilog (iverilog)

### Day 3 — Digital Logic Design with TL-Verilog and Makerchip
- Combinational logic: logic gates, multiplexers, and Makerchip fundamentals
- Sequential logic: counters and a sequential calculator lab
- Pipelined logic: timing abstraction, pipeline advantages, and hazard-condition labs
- Introduction to validity ("valid-when") logic and hierarchical design

### Day 4 — Single-Cycle RISC-V CPU Micro-architecture
- Single-cycle RV32I CPU architecture overview
- Program counter, instruction fetch, and instruction decode logic (R/I/S/B/U/J types)
- Register file read/write and ALU implementation (ADD/ADDI)
- Branch instruction implementation and a basic self-checking testbench

### Day 5 — Complete Pipelined RISC-V CPU Micro-architecture
- Control-flow and read-after-write (RAW) hazards, and pipeline valid signals
- Techniques to flush invalid cycles and redistribute pipeline logic
- Branch target correction and completing instruction decode (excluding FENCE/ECALL/EBREAK)
- Full ALU implementation
- Load/store instruction support, data memory instantiation, and jump instruction control logic

## Final Deliverable

The workshop concludes with a fully functional, pipelined **RV32I base instruction CPU core**, implemented and verified in TL-Verilog on the Makerchip platform, with waveform and block-diagram evidence included in the `images/` folder.

- 🔗 [Open the RV32I CPU implementation in Makerchip](https://makerchip.com/v173/ide/~073fmhjE/p-0g5ho)
- 📄 RTL source: [`src/`](./src)

## Tools & Technologies

| Category | Tools |
|---|---|
| ISA / Simulation | RISC-V GNU Toolchain, Spike |
| HDL / Design | TL-Verilog, Makerchip IDE |
| Language | C, RISC-V Assembly |

## Acknowledgements

This workshop was conducted by **NASSCOM** in collaboration with **VLSI System Design (VSD)**, led by **Kunal Ghosh**. All lab exercises and reference material are based on the official MYTH curriculum.

Reference: [Steve Hoover's RISC-V MYTH Workshop repository](https://github.com/stevehoover/RISC-V_MYTH_Workshop)

## Author

**Vishal Roy**  
Faculty Of Technology, University of Delhi  
[GitHub](https://github.com/VishalRoy08)

---

*This repository was created to document my learning journey and lab work for the RISC-V MYTH Workshop certification.*
