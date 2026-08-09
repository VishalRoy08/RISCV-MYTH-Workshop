# Day 2 – Session 8: Running a C Program on a RISC-V CPU

## Overview

This session marks the transition from software simulation to **hardware-level execution**. Instead of running programs only on the Spike simulator, the compiled application is executed on a **RISC-V CPU model written in Verilog**, demonstrating how software runs on processor hardware.

---

## Execution Flow

The complete process followed in this session is:

```text
C Program
     │
     ▼
RISC-V Compilation
     │
     ▼
Hex File Generation
     │
     ▼
Load into Instruction Memory
     │
     ▼
Verilog CPU Simulation
     │
     ▼
Program Execution
```

This workflow connects software development with processor implementation.

---

## CPU and Testbench

The simulation uses a **Verilog-based RISC-V CPU core** along with a **testbench**.

The testbench is responsible for:

- Initializing the simulation
- Loading the generated firmware into memory
- Providing the required environment for CPU execution
- Monitoring the program output

The CPU core acts as the **Unit Under Test (UUT)** during simulation.

---

## Firmware Generation

After compiling the C and assembly source files, the program is converted into a **hex file**.

The hex file contains:

- Machine instructions
- Program data
- Firmware that will be loaded into the processor's instruction memory

The CPU fetches and executes these instructions during simulation.

---

## Automation Script

A shell script is used to automate the workflow by:

- Compiling the source code
- Generating the firmware files
- Compiling the Verilog design
- Launching the simulation

This simplifies the complete build and execution process.

---

## Verilog Simulation

The Verilog source files are compiled using **Icarus Verilog**, which generates a simulation executable.

Running the simulation allows the processor to:

- Fetch instructions from memory
- Decode each instruction
- Execute the required operations
- Produce the expected output

This closely resembles the operation of a real processor.

---

## Key Takeaways

- Software can be executed on a hardware model of a RISC-V processor.
- Compiled programs are converted into hex files before execution.
- The testbench loads firmware into memory and starts the simulation.
- Icarus Verilog is used to simulate the processor design.
- The CPU follows the standard **fetch–decode–execute** cycle while running the program.

---

## Summary

This lecture demonstrated the complete journey of a program—from C source code to execution on a Verilog-based RISC-V CPU. It established the connection between software compilation, firmware generation, memory initialization, and hardware simulation, providing an important foundation for understanding processor design and verification.