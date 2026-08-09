# Day 1 – Session 7: Understanding Unsigned Binary Numbers

## Overview

This lecture introduces the concept of representing numbers in **binary (base-2)**, which is the numbering system used by digital computers. It explains how unsigned values are stored and how their decimal equivalents can be determined.

---

## Why Binary?

Unlike humans, who commonly use the decimal system (base-10), digital circuits are built using transistors that have only two stable states. Because of this, computers naturally use binary values:

- `0` → Logic LOW
- `1` → Logic HIGH

Every piece of data processed by a processor is ultimately represented using these two values.

---

## Understanding Bit Weights

Each bit contributes a value based on its position.

Example:

```text
Binary : 1101
Weight : 8   4   2   1
```

To find the decimal value, add the weights corresponding to the bits that are **1**.

```text
1101₂ = 8 + 4 + 1 = 13₁₀
```

---

## Unsigned Number Representation

Unsigned numbers do not reserve any bit for a sign, so every bit is used to represent the magnitude.

The range of an **N-bit** unsigned number is:

```text
0 to (2ᴺ − 1)
```

Examples:

| Bit Width | Maximum Value |
|-----------|--------------:|
| 4-bit | 15 |
| 8-bit | 255 |
| 16-bit | 65,535 |
| 32-bit | 4,294,967,295 |

---

## Binary Conversion Example

Decimal **9** can be written in binary as:

```text
1001₂
```

Verification:

```text
1×8 + 0×4 + 0×2 + 1×1 = 9
```

---

## Importance in Processor Design

A processor performs all operations—such as arithmetic calculations, comparisons, and memory access—using binary values. Understanding unsigned binary numbers is therefore essential before learning instruction execution and processor architecture.

---

## Key Points

- Binary uses only two digits: **0** and **1**.
- Every bit position has a value equal to a power of two.
- Unsigned numbers represent only **zero and positive values**.
- The maximum value depends on the number of bits available.
- Binary representation is the foundation of all digital systems.

---

## Conclusion

This lecture provides the basic knowledge required to understand how numerical data is represented inside a computer. Mastering binary numbers is the first step toward learning arithmetic operations, instruction encoding, and RISC-V processor design.