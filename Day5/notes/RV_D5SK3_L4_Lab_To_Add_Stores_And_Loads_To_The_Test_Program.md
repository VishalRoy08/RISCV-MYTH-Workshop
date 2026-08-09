# Day 5 – Validating Load and Store Instructions

## 63. Lab to Add Stores and Loads to the Test Program

### Overview

This lab extends the existing RISC-V test program to verify the complete functionality of the processor's memory subsystem. After implementing data memory and load/store support, the test program is updated to confirm that values can be successfully written to memory and later retrieved.

The lab focuses on:

- store instruction verification
- load instruction verification
- data memory read/write operations
- effective address generation
- delayed load writeback
- load replay validation
- load shadow behavior
- end-to-end memory subsystem testing

By expanding the test program, the processor is now validated for arithmetic execution, branching, and memory operations within a single program.

---

## Extending the Test Program

After the summation loop completes, two additional instructions are inserted into the assembly program:

```assembly
m4_asm(SW, r0, r10, 100)
m4_asm(LW, r15, r0, 100)
```

These instructions verify that data can be stored in memory and correctly loaded back into a register.

---

## Store Instruction

The first instruction stores the accumulated sum into data memory.

```assembly
SW r0, r10, 100
```

The effective address is computed as:

```text
Address = rs1 + immediate
```

Since the base register (`r0`) always contains zero, the memory address equals the immediate offset.

The calculated address is converted into a word index before accessing the data memory, allowing the processor to store the computed value at the correct memory location.

---

## Load Instruction

The second instruction retrieves the previously stored value.

```assembly
LW r15, r0, 100
```

This verifies the complete load pipeline, including:

- memory read operation
- delayed memory response
- load replay mechanism
- register file writeback
- load hazard handling

After the delayed writeback completes, register `r15` should contain the same value that was previously stored.

---

## Updating the Testbench

Earlier verification checked the result stored in register `x10`.

Since the processor now performs both a store and a subsequent load, the pass condition is modified to monitor register `x15`, which receives the loaded value.

The simulation passes only if:

- the arithmetic operations execute correctly
- the branch logic functions properly
- the store successfully writes to memory
- the load retrieves the correct value
- the delayed writeback updates the destination register

This provides end-to-end verification of the complete memory datapath.

---

## Load Shadow Behavior

Because memory access requires additional cycles, the load instruction introduces a temporary load shadow.

During this period:

- invalid pipeline slots are inserted
- dependent instructions are delayed
- memory returns the requested data
- the destination register is updated through delayed writeback

This ensures that subsequent instructions never observe incomplete or unavailable memory data.

---

## Verification Flow

The complete execution sequence becomes:

```text
Summation Loop
        ↓
Store Result to Memory
        ↓
Load Result from Memory
        ↓
Delayed Memory Return
        ↓
Register File Writeback
        ↓
Testbench Verification
```

This confirms that both memory write and memory read operations function correctly within the pipelined processor.

---

## Hardware Perspective

Testing both store and load instructions validates the complete memory subsystem. The processor demonstrates its ability to transfer data between architectural registers and data memory while maintaining correct pipeline timing and hazard handling.

This represents an important milestone, as the CPU now supports computation, branching, and memory access within a unified execution pipeline.

---

## MakerChip Implementation

[Click Here To Open the implementation in Makerchip](https://makerchip.com/v173/ide/~073fmhjE/p-0g5ho)

---

## Key Learning Outcomes

After completing this lab, you will understand:

- store instruction execution
- load instruction execution
- effective address generation
- data memory indexing
- memory write operations
- memory read operations
- delayed load writeback
- load replay mechanism
- load shadow handling
- end-to-end memory subsystem validation

This lab verifies that the processor can successfully execute load and store instructions using the integrated data memory, completing the implementation and validation of the RV32I memory datapath.

---

## Notes

This lab serves as the final functional verification of the processor's memory subsystem. By storing the computed result in data memory and loading it back into a different register, the test program confirms that address generation, memory access, pipeline replay, delayed writeback, and register updates all work together correctly within the pipelined CPU.
