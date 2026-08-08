# Day 1 – Session 9: Lab on Signed and Unsigned Numbers

## Overview

This lab session reinforces the concepts of **signed and unsigned number representation** through practical examples. By performing arithmetic operations and observing the results, it becomes easier to understand how processors interpret binary data.

---

## Lab Activities

The exercises covered:

- Performing arithmetic with signed and unsigned values
- Observing binary representations
- Identifying overflow conditions
- Verifying 2's complement calculations

---

## Signed vs Unsigned Arithmetic

The lab demonstrated that the same binary pattern can represent different values depending on whether it is interpreted as **signed** or **unsigned**.

- **Unsigned numbers** represent only non-negative values.
- **Signed numbers** use 2's complement to represent both positive and negative values.

---

## Overflow Observation

An important part of the lab was studying **overflow**, which occurs when a calculation exceeds the range supported by the data type.

Examples included:

- Unsigned overflow caused by exceeding the maximum value.
- Signed overflow when the result goes beyond the allowable positive or negative range.

---

## Data Type Limitation

The session also highlighted an issue caused by using an incorrect data type.

When calculating the range of a **64-bit `long long int`**, casting the result to a **32-bit `int`** produced incorrect values because the larger number could not fit within the smaller data type.

**Lesson learned:** Always choose a data type that matches the size of the values being stored.

---

## Key Takeaways

- Practically verified signed and unsigned arithmetic.
- Understood how overflow affects computation.
- Learned the importance of 2's complement representation.
- Recognized how data type selection impacts program correctness.
- Observed that processors handle signed and unsigned operations differently.

---

## Summary

This lab provided hands-on experience with binary arithmetic and overflow behavior. It strengthened the understanding of how processors store and manipulate numerical data, laying the foundation for future topics involving the RISC-V instruction set and processor design.