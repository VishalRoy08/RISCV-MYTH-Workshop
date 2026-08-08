# Day 1 – Session 8: Signed Binary Number Representation

## Overview

This session focuses on representing both **positive and negative integers** in binary. Unlike unsigned numbers, signed representation enables processors to perform arithmetic operations such as subtraction and comparisons efficiently.

---

## Need for Signed Numbers

Many computing applications require values below zero, for example:

- Arithmetic calculations
- Temperature measurements
- Address offsets
- Relative branching
- Data processing algorithms

Since unsigned numbers cannot represent negative values, processors use a dedicated signed number format.

---

## Sign Bit

In signed binary numbers, the **Most Significant Bit (MSB)** indicates the sign of the number.

| MSB | Interpretation |
|:---:|----------------|
| 0 | Positive value |
| 1 | Negative value |

For example:

```text
0101 → +5
1011 → -5 (2's complement)
```

---

## 2's Complement Representation

Most modern processors, including RISC-V, use **2's complement** to represent negative numbers.

To obtain the negative of a binary number:

1. Invert every bit.
2. Add **1** to the result.

Example:

```text
+5  = 0101
Invert → 1010
+1      1011

-5 = 1011
```

---

## Signed Number Range

For an **N-bit** signed number:

```text
Minimum = -2^(N-1)
Maximum = 2^(N-1) - 1
```

Examples:

| Bits | Value Range |
|------|-------------|
| 4 | -8 to +7 |
| 8 | -128 to +127 |
| 16 | -32,768 to +32,767 |

---

## Why 2's Complement?

Using 2's complement provides several benefits:

- Simplifies hardware design
- Uses the same adder for addition and subtraction
- Eliminates multiple representations of zero
- Makes arithmetic operations more efficient

---

## Key Takeaways

- Signed numbers allow representation of both positive and negative values.
- The MSB acts as the sign indicator.
- Modern processors use **2's complement** representation.
- Every signed number has a limited range based on the available bit width.
- Understanding signed arithmetic is essential for ALU and processor design.

---

## Summary

This lecture introduced signed binary representation and explained why 2's complement is the preferred method in modern processors. These concepts are fundamental for implementing arithmetic operations and understanding how CPUs process signed data.