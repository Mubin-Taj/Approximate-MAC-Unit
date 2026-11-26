# Approximate-MAC-Unit
Verilog-based Approximate Multiply-Accumulate (MAC) architecture featuring custom partial-product generation and selectable truncation levels for FPGA implementation.

# Approximate MAC Unit for Edge-AI Acceleration

## 1. Project Overview

The **Approximate Multiply-Accumulate (MAC) Unit** is a Verilog HDL-based digital hardware design developed to explore hardware-efficient arithmetic architectures for Edge-AI applications.

A Multiply-Accumulate unit performs multiplication followed by accumulation and is widely used in digital signal processing, machine learning and neural network computations.

This project implements an approximate MAC architecture using custom partial-product generation and selectable truncation levels. Approximation is introduced in selected least significant bit (LSB) positions using 2-bit OR logic to reduce computational complexity.

The design also includes an exact MAC implementation for functional reference and comparison.

## 2. Problem Statement

Conventional exact MAC units perform multiplication and accumulation with full numerical precision. However, exact arithmetic operations can introduce additional hardware complexity in applications where small computational errors may be acceptable.

Edge-AI devices often operate under constraints involving hardware resources, energy consumption and processing requirements.

Therefore, this project explores an approximate arithmetic architecture that provides selectable approximation levels while maintaining the basic Multiply-Accumulate functionality.

## 3. Project Objectives

- Design an 8-bit approximate multiplier using Verilog HDL.
- Implement custom partial-product generation.
- Introduce approximation using 2-bit OR logic in selected LSB positions.
- Support multiple selectable truncation levels.
- Develop an approximate MAC architecture.
- Implement an exact MAC reference design for comparison.
- Verify functionality through simulation.
- Target FPGA implementation using the Nexys A7 development board.

## 4. Proposed Architecture

The proposed architecture consists of the following major functional blocks:

1. **Input Interface:** Accepts the input operands.
2. **Partial-Product Generation:** Generates partial products using the custom multiplication approach.
3. **Approximation Logic:** Applies 2-bit OR-based approximation in selected LSB positions.
4. **Truncation-Level Selection:** Allows different approximation levels to be selected.
5. **Accumulation Unit:** Adds the multiplication result to the accumulated value.
6. **Output Interface:** Provides the final MAC result.

The architecture is designed to support different approximation configurations.

## 5. Approximation Methodology

The proposed design uses a custom partial-product generation technique.

Instead of relying entirely on conventional exact partial-product processing, approximation is introduced in selected least significant bit positions.

The main approximation technique includes:

- Generation of partial products.
- Application of 2-bit OR logic in selected LSB positions.
- Selection of different truncation configurations.
- Generation of the approximate multiplication result.
- Accumulation of the multiplication result.

The purpose is to explore the trade-off between arithmetic accuracy and hardware implementation complexity.

## 6. Multiple Truncation Levels

One of the important features of this architecture is the support for multiple selectable truncation levels.

Different truncation configurations allow the design to operate with different approximation settings.

This provides flexibility compared with an architecture that uses only one fixed approximation configuration.

The selectable modes can be evaluated to study their effect on numerical accuracy and hardware implementation.

## 7. Verilog RTL Implementation

The project is implemented using Verilog HDL.

The design is divided into separate modules for better readability, modularity and verification.

The major RTL components include:

- Approximate MAC module.
- Approximate 8-bit multiplier.
- Exact MAC reference module.
- Nexys A7 top-level module.
- Testbench for functional verification.

## 8. Simulation and Verification

Functional verification is performed using a Verilog testbench.

The testbench applies input combinations to the approximate MAC design and observes the resulting output.

The simulation waveform is included in this repository to demonstrate the design's simulation activity.

An exact MAC reference implementation is also provided for comparison.

**Simulation evidence:** See `simulation results wave form.png`.

## 9. FPGA Implementation

The project targets the **Nexys A7 FPGA development board**, which uses an Artix-7 FPGA device.

The repository includes the following FPGA-related files:

- `nexys_mac_top.v` – FPGA top-level module.
- `nexys_a7.xdc` – FPGA pin constraint file.

The design is intended to interface with FPGA inputs and display the computed output through the available output interface.

Vivado is used for RTL synthesis, implementation and bitstream generation.

## 10. Tools and Technologies

| Category                | Technology |
| HDL                     | Verilog HDL |
| Design approach         | RTL Design |
| Arithmetic architecture | Approximate MAC |
| Approximation technique | Partial-product approximation |
| FPGA platform           | Nexys A7 |
| FPGA family             | Artix-7 |
| Design tool             | Xilinx Vivado |
| Version control         | GitHub |

## 11. Applications

Potential application areas include:

- Edge-AI accelerators.
- Neural network computing.
- Digital Signal Processing (DSP).
- Image processing.
- Resource-conscious arithmetic hardware.

These are potential application areas; application-specific performance requires further evaluation.

## 12. Future Enhancements

- Perform detailed error analysis against the exact MAC design.
- Evaluate different truncation configurations.
- Measure FPGA LUT, FF and DSP resource utilization.
- Analyze critical path delay and maximum operating frequency.
- Evaluate power consumption.
- Explore further optimization of the partial-product generation architecture.
- Extend the architecture for larger operand widths.

## 13. Repository Structure

```text
Approximate-MAC-Unit/
│
├── approx_mac.v
├── approx_multiplier_8bit.v
├── exact_mac.v
├── nexys_a7.xdc
├── nexys_mac_top.v
├── tb_approx_mac.v
├── simulation results wave form.png
├── README.md
└── README.txt
```

## 14. Conclusion

This project explores the design of an approximate Multiply-Accumulate architecture using Verilog HDL.

By incorporating custom partial-product generation, 2-bit OR-based approximation and selectable truncation levels, the design provides a platform for studying approximate arithmetic hardware.

The project demonstrates RTL design, modular Verilog development, simulation-based verification and FPGA-oriented implementation.

---

**Project:** Approximate MAC Unit (Edge-AI Acceleration)

**Domain:** Digital Design / VLSI / FPGA Design

**Language:** Verilog HDL
