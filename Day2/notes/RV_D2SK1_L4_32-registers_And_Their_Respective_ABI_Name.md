# Day 2 – Session 4: Registers and Their ABI Names

## Overview

This session introduces the **RISC-V register file**, the different instruction formats used in the RV64I ISA, and the **Application Binary Interface (ABI)** register naming convention. It explains how registers are encoded and why RISC-V provides exactly **32 general-purpose registers**.

---

## RV64I Base Integer Instructions

The **RV64I** instruction set defines the basic integer operations supported by a 64-bit RISC-V processor.

Previously discussed instructions such as:

- `ld`
- `add`
- `sd`

are all part of this base instruction set.

---

## Instruction Formats

RISC-V groups instructions into different formats based on their operands and encoding.

### R-Type

Used for operations involving only registers.

Example:

```assembly
add x8, x24, x8
```

Contains:

- Source registers (`rs1`, `rs2`)
- Destination register (`rd`)

---

### I-Type

Used when an instruction includes an **immediate value**.

Example:

```assembly
ld x8, 16(x23)
```

Contains:

- Base register (`rs1`)
- Immediate offset
- Destination register (`rd`)

---

### S-Type

Used for storing register data into memory.

Example:

```assembly
sd x8, 8(x23)
```

Contains:

- Source register
- Base register
- Immediate value

---

## Why Does RISC-V Have 32 Registers?

Each register is identified using a **5-bit binary value**.

```text
2⁵ = 32
```

Therefore, five bits can uniquely encode **32 registers**, numbered:

```text
x0 to x31
```

This provides enough registers for efficient program execution while keeping instruction encoding compact.

---

## ABI Register Names

Although registers are numbered from **x0** to **x31**, assembly programmers typically use ABI names that describe their purpose.

Some commonly used registers are:

| Register | ABI Name | Purpose |
|----------|----------|---------|
| x0 | zero | Constant value 0 |
| x1 | ra | Return address |
| x2 | sp | Stack pointer |
| x5–x7 | t0–t2 | Temporary registers |
| x8–x9 | s0–s1 | Saved registers |
| x10–x17 | a0–a7 | Function arguments and return values |
| x18–x27 | s2–s11 | Saved registers |
| x28–x31 | t3–t6 | Temporary registers |

These names improve code readability and follow the RISC-V ABI conventions.

---

## Importance of the ABI

The ABI ensures that:

- Functions exchange data consistently.
- Registers are used according to predefined rules.
- Programs compiled by different tools remain compatible.
- Function calls and returns work correctly.

---

## Key Takeaways

- RV64I defines the base integer instruction set.
- Instructions are classified into formats such as **R-type**, **I-type**, and **S-type**.
- RISC-V contains **32 general-purpose registers** because register addresses are encoded using 5 bits.
- ABI names provide meaningful aliases for register numbers.
- Following ABI conventions enables reliable communication between software components.

---

## Summary

This lecture introduced the structure of the RISC-V register file and explained how registers are referenced using ABI names. It also covered the basic instruction formats used by the ISA, providing the foundation for understanding function calls, assembly programming, and processor implementation in later sessions.