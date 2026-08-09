# Day 5 – Load/Store Support and Memory Integration

## 61. Lab to Load Data from Memory to Register File

### Overview

This lecture completes the implementation of load instructions by enabling data fetched from memory to be written back into the register file. While the previous lecture introduced load hazards, replay logic, and pipeline control, this session completes the data path by routing memory output to the correct destination register after the required delay.

The lecture covers:

- load address generation
- delayed load writeback
- register file writeback multiplexing
- delayed destination register propagation
- delayed write enable generation
- memory-return synchronization
- load replay timing

With these additions, the processor can successfully execute load instructions and update the architectural state with values retrieved from data memory.

---

## Completing the Load Pipeline

Previously, the processor handled only the control aspect of loads by:

- detecting load instructions
- creating load shadows
- replaying the PC
- invalidating dependent instructions

This lecture completes the missing data path by writing the returned memory value into the destination register.

---

## Address Generation for Loads and Stores

Both load and store instructions compute the effective memory address using:

```text
Address = rs1 + immediate
```

Rather than introducing dedicated address-generation hardware, the existing ALU is reused to calculate memory addresses.

This allows the ALU to perform:

- arithmetic operations
- logical operations
- memory address calculations

---

## Register File Writeback Multiplexer

The processor now selects the source of register writeback based on the instruction type.

- ALU instructions write the ALU result.
- Load instructions write the data returned from memory after the required delay.

This creates a unified writeback path for different instruction classes.

---

## Delayed Register Write

Since memory data is not available immediately, the register file write operation for load instructions is postponed until the data has returned from memory.

Both the destination register index and the write enable signal are delayed so they remain synchronized with the incoming memory data.

This ensures that:

- the correct register is updated
- writeback occurs only when valid data is available

---

## Load Replay Timing

The earlier load shadow mechanism now performs its intended purpose.

The execution timeline becomes:

```text
Load Instruction
        ↓
Pipeline Shadow
        ↓
Memory Returns Data
        ↓
Register File Writeback
```

The inserted invalid cycles provide sufficient time for:

- memory access
- data return
- register file synchronization

before dependent instructions continue execution.

---

## Pipeline Flow

The completed load datapath becomes:

```text
Load Instruction
        ↓
Address Generation
        ↓
Data Memory Access
        ↓
Memory Data Return
        ↓
Delayed Register Writeback
```

---

## Hardware Perspective

Load instructions introduce latency that does not exist for purely computational operations. Instead of forcing the processor to stall completely, the pipeline delays writeback until the requested memory value becomes available.

This approach keeps the datapath synchronized while ensuring that architectural registers are updated with the correct data.

---

## MakerChip Implementation

[Click Here To Open the implementation in Makerchip](https://makerchip.com/v132/ide/~0ADf9hjY/p-0Y6hDy)

---

## Key Learning Outcomes

After completing this lecture, you will understand:

- load address generation
- memory-based execution
- delayed register file writeback
- writeback multiplexing
- delayed control signal propagation
- destination register synchronization
- memory-return timing
- load replay implementation

The processor can now successfully execute load instructions by retrieving data from memory and writing it back into the register file at the appropriate time.

---

## Notes

This lecture completes the load instruction execution path. The processor now supports end-to-end load operations, including address calculation, memory access, delayed data retrieval, and synchronized register file updates, enabling correct execution of memory read instructions within the pipelined CPU.