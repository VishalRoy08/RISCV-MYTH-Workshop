# Day 3 – Session 2: Introduction to Logic Gates

## Overview

This lecture introduces the basic building blocks of digital electronics—**logic gates**. These gates perform simple Boolean operations that are combined to create larger digital circuits such as adders, multiplexers, ALUs, and processors.

---

## Basic Logic Gates

The fundamental logic gates discussed include:

- **NOT** – Produces the inverse of the input.
- **AND** – Outputs `1` only when all inputs are `1`.
- **OR** – Outputs `1` if at least one input is `1`.
- **XOR** – Outputs `1` when the inputs are different.

The lecture also introduces:

- **NAND**
- **NOR**
- **XNOR**

Among these, **NAND** and **NOR** are universal gates, meaning any digital circuit can be built using only one of these gate types.

---

## Combinational Logic

Logic gates are connected together to form **combinational circuits**, where the output depends only on the current input values.

Examples of combinational circuits include:

- Adders
- Comparators
- Encoders
- Decoders

These circuits do not store previous states.

---

## Full Adder

A **Full Adder** is introduced as a circuit that adds three one-bit inputs:

- Input A
- Input B
- Carry-in

It produces two outputs:

- **Sum (S)**
- **Carry-out (Cout)**

Multiple full adders can be connected to build adders capable of handling larger binary numbers.

---

## Verilog Logic Operations

The lecture briefly discusses how Boolean operations are represented in Verilog for both single-bit and multi-bit signals, forming the basis for describing digital hardware.

---

## Key Takeaways

- Logic gates are the foundation of all digital systems.
- Combinational circuits generate outputs based only on present inputs.
- Full adders perform binary addition and serve as building blocks for arithmetic units.
- Universal gates such as NAND and NOR can implement any logic function.
- Verilog provides a hardware description method for implementing these circuits.

---

## Summary

This lecture establishes the fundamentals of digital logic by introducing basic logic gates, combinational circuits, and full adders. These concepts provide the groundwork for designing more complex hardware components, including the arithmetic units used inside modern RISC-V processors.