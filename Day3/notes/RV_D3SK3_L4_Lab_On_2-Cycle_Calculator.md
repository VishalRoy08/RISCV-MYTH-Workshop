# 26-RV_D3SK3_L4_Cycle_Calculator

## Overview

This lecture expands on the previously developed sequential calculator by redesigning it as a pipelined, multi-cycle system. Instead of completing every operation within a single clock cycle, the calculator distributes its work across multiple pipeline stages, enabling operation at higher clock frequencies.

Topics covered include:

- explicit pipeline creation
- stage partitioning
- multi-cycle execution
- valid and invalid computation cycles
- feedback paths
- pipeline retiming
- timing alignment
- iterative calculations

---

# Why Move to a Multi-Cycle Design?

As digital circuits become more complex, completing all computations in one clock cycle can limit the maximum operating frequency.

To overcome this limitation, the calculator is redesigned so that different parts of the computation execute in separate pipeline stages.

Advantages include:

- shorter combinational paths
- higher clock speeds
- improved scalability
- easier timing closure

---

# Dividing the Computation

Instead of performing every operation in a single stage, the design is divided into two stages.

| Pipeline Stage | Function |
|---------------|----------|
| Stage 1 | Perform arithmetic operations |
| Stage 2 | Select the required result using a multiplexer |

Separating these tasks reduces the amount of logic executed within one clock period.

---

# Multiplexer Retiming

The lecture demonstrates retiming by relocating the output multiplexer to a later pipeline stage.

This means:

- arithmetic results are generated first
- output selection occurs during the following stage
- additional pipeline registers separate the operations

Retiming changes the timing of the circuit without changing its functionality.

---

# Multi-Cycle Operation

Because the calculation now spans multiple stages, a complete result is no longer produced every clock cycle.

Instead:

- one cycle performs part of the computation
- the following cycle completes the operation

This introduces pipeline latency while allowing faster clock operation.

---

# Valid and Invalid Cycles

Not every clock cycle contains a meaningful output.

Some intermediate cycles simply transfer data between pipeline stages and should not be treated as completed calculations.

The lecture refers to these as invalid or idle computation cycles.

To distinguish useful results from intermediate values, a validity signal is introduced.

---

# Feedback Path

The calculator continues to operate iteratively.

Each newly calculated result is fed back as an input for the next calculation.

This creates a feedback loop where:

```text
Current Result
        ↓
Stored in Pipeline
        ↓
Returned as Next Input
```

Feedback enables continuous sequential calculations across multiple cycles.

---

# Increased Feedback Latency

In the original sequential calculator, feedback became available after one clock cycle.

After introducing pipelining:

- additional registers delay the feedback
- the next calculation receives the previous result after two clock cycles

This increase in latency must be considered when designing iterative hardware.

---

# Pipeline Registers

Each pipeline stage is separated by flip-flops that temporarily store intermediate values.

These registers:

- synchronize data movement
- isolate pipeline stages
- improve timing performance
- enable higher clock frequencies

---

# One-Bit Counter

The lecture modifies the earlier counter into a single-bit counter.

Its output alternates between 0 and 1 on every clock cycle.

Example:

| Clock Cycle | Counter Value |
|-------------|---------------|
| 1 | 0 |
| 2 | 1 |
| 3 | 0 |
| 4 | 1 |

This alternating pattern is used to identify different pipeline phases.

---

# Even and Odd Cycle Tracking

The one-bit counter naturally distinguishes between even and odd clock cycles.

This information is used to determine when the pipeline contains a valid result and when it is simply moving intermediate data.

---

# Valid Signal Generation

A dedicated valid signal indicates whether the current pipeline output should be considered meaningful.

When the valid signal is active:

- the output contains a completed calculation

When inactive:

- the output is ignored because the computation is still progressing through the pipeline

---

# Reset Handling

Reset logic is combined with the valid signal to initialize the calculator safely.

During reset:

- pipeline registers are cleared
- outputs are initialized
- invalid values are prevented from propagating through the circuit

---

# Output Control

To avoid using incomplete data, the calculator forces the output to zero whenever:

- the system is being reset
- the current pipeline stage does not contain a valid result

This ensures predictable and reliable operation.

---

# Pipeline Timing

The lecture demonstrates how waveform analysis can verify the movement of data through each stage.

The waveform shows:

- when calculations begin
- when intermediate values are stored
- when valid outputs appear
- how feedback is delayed by pipeline registers

Observing these timing relationships is an important part of hardware debugging.

---

# Hardware Perspective

Multi-cycle pipelines are widely used in modern processors to improve operating frequency while maintaining correct functionality.

Concepts demonstrated in this lecture are commonly found in:

- arithmetic execution units
- processor pipelines
- digital signal processors
- iterative hardware accelerators

Designers must carefully manage timing, latency, and feedback paths to ensure correct operation.

---

# Key Learning Outcomes

After completing this lecture, the learner should understand:

- how a single-cycle design can be converted into a multi-cycle pipeline
- explicit pipeline stage creation
- pipeline retiming techniques
- feedback path management
- two-cycle computation latency
- generation of valid signals
- even and odd cycle tracking
- reset handling in pipelined designs
- waveform-based timing verification

---

# Notes

This lecture demonstrates how pipelining transforms a simple sequential calculator into a timing-aware, multi-cycle hardware design. By introducing additional pipeline stages, feedback alignment, and valid-cycle control, the design becomes suitable for higher-frequency operation while preserving its original functionality.