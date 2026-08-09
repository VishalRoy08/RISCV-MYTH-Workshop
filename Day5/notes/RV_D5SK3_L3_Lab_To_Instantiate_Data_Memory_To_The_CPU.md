# Day 5 – Integrating Data Memory into the RISC-V CPU

## 62. Lab to Instantiate Data Memory to the CPU

### Overview

This lecture integrates a functional Data Memory (DMEM) into the RISC-V processor, enabling the execution of real load and store instructions. While previous lectures established the control flow and replay mechanisms for memory operations, the processor now connects to an actual memory module capable of storing and retrieving data.

The lecture covers:

- data memory (DMEM) integration
- load/store memory interfaces
- memory read and write control
- word-addressed memory access
- store data routing
- load data retrieval
- memory-backed register updates

With the addition of DMEM, the processor transitions from using placeholder load values to performing genuine memory operations.

---

## Integrating Data Memory

A dedicated data memory module is instantiated and connected to the CPU pipeline.

The memory provides:

- 32-bit word storage
- indexed memory access
- one read or write operation per cycle

This memory serves as the storage location for all load and store instructions executed by the processor.

---

## Memory Access Control

The CPU controls data memory using separate read and write enable signals.

### Read Operations

A memory read is performed only when:

- the current instruction is valid
- the instruction is a load operation

This ensures that invalid pipeline slots never access memory.

### Write Operations

Similarly, memory writes occur only when:

- the instruction is valid
- the instruction is identified as a store

This prevents unintended modifications to memory contents.

---

## Memory Address Generation

The effective memory address is calculated by the ALU using:

```text
Address = rs1 + immediate
```

Since the data memory is organized as a word-addressed array, the processor ignores the two least significant address bits.

The resulting address is converted into a memory index before accessing DMEM.

---

## Store Data Path

For store instructions, the value written into memory comes directly from the second source register (`rs2`).

The data flow becomes:

```text
Register File
      ↓
Source Register 2
      ↓
Data Memory Write Port
```

This allows register contents to be stored in memory at the computed address.

---

## Load Data Path

Earlier implementations used a temporary placeholder value to simulate memory reads.

With DMEM connected, the processor now receives actual data returned from memory.

The load pipeline becomes:

```text
Load Instruction
        ↓
Address Generation
        ↓
Data Memory Read
        ↓
Memory Data Return
        ↓
Delayed Register Writeback
```

The previously implemented replay and delayed writeback mechanisms remain unchanged, allowing real memory data to be written into the destination register once it becomes available.

---

## Pipeline Integration

The complete memory execution flow is now:

```text
Load/Store Instruction
          ↓
Address Generation
          ↓
Data Memory Access
          ↓
Memory Read/Write
          ↓
Register File Update (Loads)
```

This fully integrates memory operations into the processor pipeline.

---

## Hardware Perspective

Data memory extends the processor beyond pure computation by providing persistent storage for program data. The ALU generates memory addresses, control logic determines whether to read or write, and the delayed writeback path ensures that load instructions correctly synchronize with the memory subsystem.

This integration demonstrates how computation and memory access work together within a pipelined processor.

---

## MakerChip Implementation

[Click Here To Open the implementation in Makerchip](https://makerchip.com/v132/ide/~0ADf9hjY/p-0Y6hDy)

---

## Key Learning Outcomes

After completing this lecture, you will understand:

- data memory integration
- load/store memory interfaces
- memory read and write control
- word-addressed memory organization
- effective address generation
- store data routing
- memory-backed load execution
- delayed load writeback
- processor memory subsystem integration

This lecture completes the implementation of the processor's memory subsystem, enabling the CPU to execute load and store instructions using actual data memory instead of placeholder values.

---

## Notes

With the integration of data memory, the processor now supports complete memory operations—from generating effective addresses and accessing memory to storing data and writing loaded values back into the register file. This marks a significant milestone in the development of a functional RV32I processor capable of handling both computation and data storage.