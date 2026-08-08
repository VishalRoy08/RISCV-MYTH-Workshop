# Day 1 – Session 1: Introduction to the RISC-V Based MYTH Workshop

## Introduction

This session marks the beginning of the **RISC-V Based MYTH (Microprocessor for You in Thirty Hours)** workshop organized by **VLSI System Design (VSD)** in collaboration with **NASSCOM**. It introduces the purpose of the program, the technologies that will be explored, and the practical approach followed throughout the workshop.

The course combines theoretical concepts with hands-on implementation, enabling participants to understand how software instructions are executed by computer hardware.

---

## Workshop Goals

The primary objectives of this workshop are to:

- Develop a strong understanding of the RISC-V Instruction Set Architecture (ISA).
- Learn how C programs are translated into executable machine code.
- Explore the GNU toolchain used for compiling and debugging applications.
- Understand the role of the Application Binary Interface (ABI) in software execution.
- Design digital logic using TL-Verilog.
- Build and simulate a simple RISC-V processor using Makerchip.

---

## Topics Introduced

### Understanding RISC-V

RISC-V is an open and royalty-free instruction set architecture that allows anyone to design compatible processors. Its modular structure makes it suitable for a wide range of applications, from embedded systems to high-performance computing.

---

### Connecting Software and Hardware

The session provides an overview of the journey of a program:

1. Writing source code in C.
2. Compiling the program using the GNU compiler.
3. Generating assembly and machine code.
4. Executing instructions on processor hardware.

This flow helps explain how software interacts with the underlying processor.

---

### Workshop Roadmap

The complete workshop is organized into five learning stages:

| Day | Main Focus |
|-----|------------|
| Day 1 | Introduction to RISC-V and GNU Toolchain |
| Day 2 | ABI, Assembly Language, and Verification Flow |
| Day 3 | Digital Logic Design with TL-Verilog |
| Day 4 | Building a Basic RISC-V CPU |
| Day 5 | Developing a Simple Pipelined Processor |

Each stage builds upon the previous one to gradually develop a complete understanding of processor design.

---

## Software and Development Tools

The workshop introduces several tools that are widely used in processor development:

- GNU Compiler Toolchain
- Spike RISC-V Simulator
- Makerchip Online IDE
- TL-Verilog
- Icarus Verilog Simulator

These tools are used throughout the course to compile, simulate, verify, and implement processor components.

---

## Key Learning Outcomes

After completing this workshop, participants should be able to:

- Explain the basic principles of the RISC-V architecture.
- Compile and analyze C programs using the GNU toolchain.
- Interpret generated assembly code.
- Design digital circuits using TL-Verilog.
- Understand the operation of a simple processor datapath.
- Implement and simulate a basic pipelined RISC-V CPU.

---

## Summary

The introductory session provides a roadmap for the entire workshop and explains how the different topics are connected. Rather than focusing on implementation details, it establishes the foundation required for the practical sessions that follow. The upcoming lectures progressively transition from software concepts to hardware implementation, giving participants a complete view of processor design.

---

## Personal Notes

- RISC-V is an open-source ISA that encourages innovation and customization.
- The workshop follows a practical learning approach with regular hands-on exercises.
- Makerchip and TL-Verilog will be used extensively during the processor design sections.
- Understanding the compilation flow is essential before studying processor internals.
- This session serves as the foundation for the remaining four days of the workshop.