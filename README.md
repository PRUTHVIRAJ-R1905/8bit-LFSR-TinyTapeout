![GDS](../../workflows/gds/badge.svg) ![Docs](../../workflows/docs/badge.svg) ![Test](../../workflows/test/badge.svg)

# 8-bit LFSR Pseudo-Random Number Generator

## Project Overview

This project implements an 8-bit Linear Feedback Shift Register (LFSR) to generate a sequence of pseudo-random 8-bit values using Verilog HDL.

An LFSR is a sequential digital circuit that uses shift registers and XOR feedback logic to produce a deterministic sequence of bit patterns. With a suitable feedback configuration and a non-zero initial seed, an 8-bit maximal-length LFSR can generate 255 unique non-zero states before repeating.

The design is developed for the Tiny Tapeout platform, targeting the SKY130 standard-cell technology.

## Objectives

- Design an 8-bit LFSR using Verilog HDL.
- Generate pseudo-random bit sequences using XOR feedback.
- Support reset, enable, hold, and seed-loading operations.
- Verify the functionality using Cocotb-based simulation.
- Implement the design through the Tiny Tapeout RTL-to-GDS flow.

## Working Principle

The LFSR consists of an 8-bit shift register and XOR feedback logic.

1. An initial non-zero 8-bit seed is loaded into the register.
2. The register shifts its contents on each active clock edge when enabled.
3. Selected register bits are XORed to generate the feedback bit.
4. The feedback bit is inserted into the register.
5. This process repeats to generate a deterministic pseudo-random sequence.

The generated sequence depends on the initial seed and feedback-tap configuration.

## Features

- 8-bit LFSR architecture.
- Pseudo-random sequence generation.
- Reset functionality.
- Programmable seed loading.
- Enable and hold control.
- Zero-seed protection.
- Automatic reseeding support.
- Output enable control for Tiny Tapeout.

## Design Specifications

| Parameter | Description |
|---|---|
| Design | 8-bit LFSR |
| HDL | Verilog |
| Architecture | Linear Feedback Shift Register |
| Register width | 8 bits |
| Feedback logic | XOR |
| Maximum sequence length | 255 states |
| Verification | Cocotb |
| Target technology | SKY130 |
| Platform | Tiny Tapeout |

## Verification

The design is verified using Cocotb-based functional simulation.

The testbench checks:

- Reset and default seed operation.
- All 255 LFSR states.
- Run-disabled and hold operation.
- Enable-disabled operation.
- Updated seed and manual reseeding.
- Zero-seed protection.
- Automatic reseeding after 16 generations.
- Tiny Tapeout output-enable functionality.

All the above checks passed in the local Cocotb simulation.

## Tools and Technologies

- Verilog HDL
- Cocotb
- Python
- Icarus Verilog
- Git and GitHub
- Tiny Tapeout
- SKY130 technology

## Applications

- Pseudo-random pattern generation.
- Digital circuit testing.
- Built-in self-test (BIST) applications.
- Hardware sequence generation.
- Digital communication and scrambling concepts.

## Project Documentation

For more information about the design and implementation, refer to [Project Documentation](docs/info.md).

## Acknowledgement

This project was executed by Pruthviraj R, Rohit N Katti, Pavan Gowda HU, and Rohit from R.V. College of Engineering (RVCE), under the esteemed guidance of Dr. Shylashree N and Dr. Eleena M, Department of Electronics and Communication Engineering (ECE), RVCE.
We sincerely acknowledge the Centre of Excellence in Integrated Circuits and Systems (CoE-ICAS) and the Department of ECE, RVCE, for providing the necessary infrastructure and resources to complete this work.
Our special gratitude goes to Dr. H V Ravish Aradhya (Head of the Department, ECE), Dr. K R Usha Rani (Associate Dean – PG), Dr. K S Geetha (Vice Principal), and Dr. K N Subramanya (Principal) for their continuous support and encouragement. 
We acknowledge the Tiny Tapeout initiative for providing an accessible platform to learn and implement digital hardware designs and gain practical experience with the ASIC design flow.
