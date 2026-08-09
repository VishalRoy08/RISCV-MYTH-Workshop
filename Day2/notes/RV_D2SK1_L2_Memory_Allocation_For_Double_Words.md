# Day 2 – Session 2: Memory Allocation for Double Words

## Overview

This session explains how **64-bit data (double words)** is stored in memory and accessed by a RISC-V processor. It also introduces **byte-addressable memory** and the concept of **little-endian storage**, which is used by the RISC-V architecture.

---

## 64-Bit Data Representation

In a 64-bit RISC-V system:

- Each general-purpose register is **64 bits wide**.
- A 64-bit value is also called a **double word (8 bytes)**.
- Bits are numbered from **0 (LSB)** to **63 (MSB)**.

```text
MSB                                     LSB
Bit 63 ----------------------------- Bit 0
```

---

## Byte-Addressable Memory

Memory is organized into individual bytes.

- One memory address stores **1 byte (8 bits)**.
- A 64-bit value therefore occupies **8 consecutive memory locations**.

Example:

| Address | Data Stored |
|---------|-------------|
| M[0] | Byte 0 |
| M[1] | Byte 1 |
| M[2] | Byte 2 |
| ... | ... |
| M[7] | Byte 7 |

---

## Little-Endian Storage

RISC-V follows the **little-endian** memory format.

This means:

- The **least significant byte (LSB)** is stored at the **lowest memory address**.
- The **most significant byte (MSB)** is stored at the **highest memory address**.

```text
Lowest Address                    Highest Address
+------+------+------+------+------+------+------+------+
| LSB  |      |      |      |      |      |      | MSB  |
+------+------+------+------+------+------+------+------+
```

This arrangement is defined by the RISC-V ISA.

---

## Memory vs Registers

Registers provide **fast storage**, but their number is limited. Most program data is therefore stored in **main memory** and moved into registers only when needed.

This is the reason load instructions play an important role in a **load-store architecture** like RISC-V.

---

## Double Word Allocation

Since each double word occupies **8 bytes**, consecutive values are stored with an address difference of 8 bytes.

Example:

| Double Word | Address Range |
|-------------|---------------|
| First | 0 – 7 |
| Second | 8 – 15 |
| Third | 16 – 23 |

---

## Key Takeaways

- A double word contains **64 bits (8 bytes)**.
- Memory is **byte-addressable**, with one byte per address.
- RISC-V uses **little-endian** byte ordering.
- Large data values are reconstructed by combining multiple bytes.
- Registers are limited, so memory is used for long-term data storage.

---

## Summary

This lecture introduced the organization of 64-bit data in memory and explained how byte-addressable memory works in a RISC-V system. Understanding memory layout and endianness is essential before learning **load/store instructions**, memory access, and processor datapath design.