# Day 1 – Session 2: From Applications to Hardware

## Introduction

In this session, the complete path followed by a software application before it executes on a processor is introduced. It explains how programs written by developers are gradually converted into machine-level instructions that a processor can understand and execute.

This lecture highlights the importance of the **Instruction Set Architecture (ISA)** as the interface connecting software and hardware.

---

## Software-to-Hardware Execution Flow

The journey of a program can be represented as:

```text
Application
     │
     ▼
Operating System
     │
     ▼
Compiler
     │
     ▼
Assembly Language
     │
     ▼
Instruction Set Architecture (ISA)
     │
     ▼
Processor Hardware
```

Each layer has a specific role in converting high-level code into executable machine instructions.

---

## High-Level Applications

Applications are developed using programming languages that are easy for humans to read and write. These languages focus on solving problems rather than interacting directly with hardware.

Some common programming languages include:

- C
- C++
- Python
- Java

Typical examples of applications are:

- Web browsers
- Mobile applications
- Embedded firmware
- Desktop software
- System utilities

Since processors cannot execute these languages directly, translation is required.

---

## Role of the Operating System

The Operating System (OS) acts as a bridge between user applications and the computer hardware.

Its major responsibilities include:

- Managing processor time
- Allocating memory
- Handling files and storage
- Managing input/output devices
- Providing services required by applications

Popular operating systems include:

- Linux
- Windows
- macOS

The OS ensures that multiple applications can run efficiently without interfering with one another.

---

## Compiler

A compiler converts source code into assembly language or machine code that is compatible with a particular processor architecture.

For the RISC-V ecosystem, the **GNU Compiler Collection (GCC)** is commonly used.

The compiler performs tasks such as:

- Translating high-level code
- Optimizing program performance
- Generating assembly instructions
- Producing executable binaries

Basic compilation flow:

```text
C Source Code
      │
      ▼
GNU Compiler
      │
      ▼
RISC-V Assembly Code
```

---

## Assembly Language

Assembly language is a low-level programming language that closely represents processor instructions.

Each assembly instruction usually performs a simple operation.

Example:

```assembly
add x5, x1, x2
```

This instruction performs the following actions:

- Reads the value stored in register **x1**
- Reads the value stored in register **x2**
- Adds both values
- Stores the result in register **x5**

Assembly programs are specific to a particular Instruction Set Architecture.

---

## Instruction Set Architecture (ISA)

The Instruction Set Architecture defines how software communicates with processor hardware.

An ISA specifies:

- Available instructions
- Register set
- Instruction formats
- Data types
- Addressing methods
- Memory access operations

In this workshop, the architecture being studied is **RISC-V**, an open-standard ISA that supports processor customization and innovation.

---

## Why RISC-V?

RISC-V has become increasingly popular because it offers several advantages:

- Open-source architecture
- No licensing fees
- Modular instruction extensions
- Easy to customize
- Suitable for education, research, and commercial products
- Growing industry adoption

Its openness enables developers and researchers to design processors without proprietary restrictions.

---

## Hardware Execution

After compilation, the processor fetches machine instructions from memory and executes them sequentially.

For every instruction, the processor typically performs the following steps:

1. Fetch the instruction from memory.
2. Decode the instruction.
3. Execute the required operation.
4. Access memory if needed.
5. Store the result.

These operations form the basic instruction execution cycle used in modern processors.

---

## Key Takeaways

After completing this session, I understood:

- How software is transformed into executable machine instructions.
- The responsibilities of the operating system during program execution.
- The purpose of a compiler in generating assembly code.
- The importance of assembly language in processor programming.
- The role of the Instruction Set Architecture as the connection between software and hardware.
- Why RISC-V is becoming a widely adopted open-standard ISA.

---

## Summary

This lecture establishes the relationship between software development and processor hardware. It explains each stage involved in converting a high-level program into instructions that can be executed by a CPU. Understanding this execution flow provides the necessary foundation for studying RISC-V assembly language, processor architecture, and CPU implementation in the later sessions of the workshop.

---

## Personal Notes

- Every software application eventually executes as machine instructions.
- The compiler is responsible for translating source code into ISA-specific instructions.
- The ISA acts as the communication interface between software and hardware.
- RISC-V's open architecture makes it ideal for learning processor design.
- Understanding the software-to-hardware flow is essential before exploring CPU microarchitecture and RTL design.