# Day 2 – Session 3: Load, Add, and Store Instructions

## Overview

This session introduces three fundamental RISC-V instructions used in almost every program:

- **`ld` (Load Double Word)** – Reads data from memory into a register.
- **`add`** – Performs arithmetic using register values.
- **`sd` (Store Double Word)** – Writes register data back to memory.

Together, these instructions demonstrate how data moves between memory and the processor.

---

## Loading Data from Memory

The `ld` instruction is used to transfer a 64-bit value from memory into a register.

Example:

```assembly
ld x8, 16(x23)
```

Here:

- `x8` → destination register
- `x23` → base address register
- `16` → offset from the base address

The processor first calculates the effective address:

```text
Effective Address = Base Address + Offset
```

It then loads the 8-byte value from memory into register `x8`.

---

## Performing Arithmetic

Once data is available in registers, arithmetic operations can be performed.

Example:

```assembly
add x8, x24, x8
```

Operation:

```text
x8 = x24 + x8
```

The ALU reads the values from the source registers, performs the addition, and stores the result in the destination register.

---

## Storing Results Back to Memory

To save the computed result, the `sd` instruction is used.

Example:

```assembly
sd x8, 8(x23)
```

This stores the contents of register `x8` into memory at the address calculated using the base register and offset.

---

## Instruction Encoding

Although the processor works with 64-bit data, standard RISC-V instructions are **32 bits long**.

Each instruction contains fields such as:

- Opcode
- Destination register (`rd`)
- Source registers (`rs1`, `rs2`)
- Immediate value
- Function bits (`funct3` / `funct7`)

These fields allow the processor to decode and execute the required operation.

---

## Memory and Register Interaction

RISC-V follows a **load-store architecture**, meaning:

- Data must first be loaded from memory into registers.
- Arithmetic operations are performed only on registers.
- Results are stored back to memory when required.

This design keeps the processor efficient while using memory for long-term storage.

---

## Key Takeaways

- `ld` loads a double word from memory into a register.
- `add` performs arithmetic using register operands.
- `sd` writes register data back to memory.
- Memory addresses are calculated using a base register and an offset.
- RISC-V instructions are encoded into fixed 32-bit instruction formats.

---

## Summary

This lecture demonstrated the complete data flow in a RISC-V processor—from loading data into registers, processing it using the ALU, and storing the result back in memory. It also introduced the basic structure of RISC-V instruction encoding, preparing the foundation for understanding instruction formats and processor implementation.