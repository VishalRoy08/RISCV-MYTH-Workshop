# Day 5 – Completing the RV32I Arithmetic Logic Unit (ALU)

## Overview

This lab completes the implementation of the Arithmetic Logic Unit (ALU) by adding support for the remaining required RV32I instructions. The ALU is expanded beyond basic addition to perform arithmetic, logical, comparison, and shift operations based on the decoded instruction, making it capable of executing a much wider range of instructions.

## Objectives

- Complete the ALU implementation for the required RV32I instructions
- Support arithmetic and logical operations
- Implement comparison instructions
- Add shift operations
- Execute both register-register and immediate instructions
- Generate the correct ALU result for each instruction

## Key Concepts Covered

- Arithmetic operations
- Logical operations
- Comparison operations
- Shift operations
- Immediate instruction execution
- Register-register instruction execution
- ALU result selection
- Verilog operator mapping

## Implementation Highlights

### Expanded ALU Operations

The ALU is extended to support multiple instruction types by selecting the appropriate operation according to the decoded control signals. This enables the processor to execute a broader subset of the RV32I instruction set.

### Arithmetic Operations

Basic arithmetic instructions perform calculations using either two register operands or a register and an immediate value, depending on the instruction format.

### Logical Operations

Logical instructions manipulate operand bits using standard bitwise operations such as AND, OR, and XOR, producing the corresponding ALU result.

### Comparison Operations

Comparison instructions evaluate relationships between operands and generate results that can later be used for conditional execution and decision-making within the processor.

### Shift Operations

Both left and right shift operations are implemented using Verilog shift operators, allowing operands to be shifted by the specified number of bit positions.

### Verilog Operator Mapping

The implementation makes use of native Verilog operators to perform ALU computations efficiently, including:

| Operation | Verilog Operator |
|-----------|------------------|
| Addition | `+` |
| Subtraction | `-` |
| AND | `&` |
| OR | `\|` |
| XOR | `^` |
| Left Shift | `<<` |
| Right Shift | `>>` |

## Result

After completing the ALU:

- The processor supports the remaining required RV32I ALU instructions.
- Arithmetic, logical, comparison, and shift operations execute correctly.
- Both register-register and immediate instructions are handled by the execution stage.
- The ALU becomes a fully functional execution unit for the implemented instruction set.

## Learning Outcomes

Through this lab, I learned how to:

- Design a complete ALU for a RISC-V processor
- Implement multiple instruction types within a single execution unit
- Map RV32I operations to Verilog operators
- Perform arithmetic, logical, comparison, and shift operations
- Select the correct ALU output based on decoded instruction signals

## Conclusion

This lab completes the core execution hardware of the processor by expanding the ALU to support the remaining required RV32I operations. With a more capable execution unit, the processor is now prepared to execute a significantly larger portion of the instruction set while maintaining a clean and modular datapath design.