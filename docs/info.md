## How it works

This project implements an 8-bit Linear Feedback Shift Register (LFSR) to generate pseudo-random 8-bit sequences using Verilog HDL.

The design consists of an 8-bit shift register and XOR feedback logic. A non-zero initial seed is loaded into the register. On every active clock edge, when the enable signal is asserted, the register shifts its contents and inserts a new feedback bit generated using the selected XOR feedback taps.

The LFSR generates a deterministic sequence of pseudo-random values. With the selected feedback configuration and a non-zero seed, it can generate up to 255 unique non-zero states before repeating.

### Main features

- 8-bit LFSR-based pseudo-random sequence generation.
- Synchronous reset functionality.
- Programmable seed loading.
- Enable and hold control.
- Zero-seed protection to prevent the lock-up state.
- Manual and automatic reseeding support.
- Output enable control.

### How to test

The design can be tested using the Tiny Tapeout test environment or a Cocotb-based simulation.

The following operations are verified:

1. Apply reset and check the initial seed value.
2. Enable the LFSR and verify that the register generates new pseudo-random states.
3. Check the generated sequence for all 255 non-zero states.
4. Disable the enable signal and verify that the register holds its previous value.
5. Load a new seed and verify that sequence generation starts from the updated seed.
6. Test manual reseeding functionality.
7. Apply a zero seed and verify zero-seed protection.
8. Verify automatic reseeding after 16 generations.
9. Check the output-enable functionality.

The functional design is verified using Cocotb, Python and Icarus Verilog.

### External hardware

No external hardware is required.

The design is implemented entirely using digital logic and is intended to run as a standalone Tiny Tapeout ASIC design using the SKY130 standard-cell technology.
