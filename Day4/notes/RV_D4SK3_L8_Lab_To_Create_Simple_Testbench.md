# Day 4 – Creating a Simple Testbench

## Overview

This lab introduces a basic verification approach for the RISC-V processor using MakerChip's built-in pass/fail signaling. Instead of manually inspecting waveforms, the processor automatically checks whether the program produces the expected result and reports a successful simulation when the verification condition is met.

The implementation covers:

- Simulation pass signaling
- Register value verification
- Automatic program validation
- Testbench integration
- Functional correctness checking

---

## Objectives

- Create a simple testbench for the processor.
- Verify the output of the sample RISC-V program.
- Monitor the final value stored in the destination register.
- Automatically indicate successful execution when the expected result is produced.
- Simplify simulation-based functional verification.

---

## Implementation Summary

The testbench continuously monitors register **x10**, which stores the final result of the summation program.

A pass signal is generated when the register contains the expected value, indicating that the processor has correctly executed the program.

To improve waveform analysis, the pass condition is intentionally delayed by a few cycles before ending the simulation. This provides additional visibility into the processor's final execution stages without affecting the correctness of the verification.

---

## Verification Flow

```text
Execute Program
        ↓
Monitor Register x10
        ↓
Compare with Expected Result
        ↓
Generate Pass Signal
        ↓
End Simulation
```

---

## Key Concepts Learned

- Basic CPU testbench design
- Simulation-based verification
- Register monitoring
- Automatic pass/fail signaling
- Functional validation using architectural state
- Waveform-assisted debugging
- MakerChip verification workflow

---

## Result

After completing this lab, the processor can automatically verify the correctness of program execution by checking the expected register value. The addition of a simple testbench eliminates manual result inspection and provides a straightforward method for validating CPU functionality during simulation.