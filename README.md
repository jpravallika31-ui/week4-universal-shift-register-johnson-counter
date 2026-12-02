# Week 4: Universal Shift Register (4-Bit) & Johnson Ring Counter

## Project Overview
This project implements a 4-bit Universal Shift Register and a 4-bit Johnson Ring Counter using Verilog HDL. Both designs are verified through simulation using Icarus Verilog.

## 1. Universal Shift Register (4-Bit)

The Universal Shift Register supports four operating modes using a 2-bit selection input.

| Select (`sel`) | Operation | Description |
|---|---|---|
| `00` | Hold | Retains the previous value |
| `01` | Shift Right | Shifts data one bit to the right |
| `10` | Shift Left | Shifts data one bit to the left |
| `11` | Parallel Load | Loads 4-bit parallel input |

Features:
- 4-bit data register
- Synchronous clock operation
- Active-low asynchronous reset
- Four selectable operating modes

## 2. Johnson Ring Counter

A 4-bit Johnson Counter uses inverted feedback logic to generate an eight-state sequence.

Expected sequence:

`0000 → 0001 → 0011 → 0111 → 1111 → 1110 → 1100 → 1000 → 0000`

Features:
- 4-bit counter
- Active-low asynchronous reset
- Inverted feedback mechanism
- Eight-state repeating sequence

## 3. Verification and Simulation

The testbench verifies:
- Reset initialization
- Parallel loading
- Hold operation
- Shift-right operation
- Shift-left operation
- Johnson Counter sequence

Simulation tools:
- EDA Playground
- Icarus Verilog
- EPWave

## 4. Project Files

| File | Description |
|---|---|
| `design.sv` | Universal Shift Register and Johnson Counter modules |
| `testbench.sv` | Testbench for both designs |
| `week4_waveform.png` | Simulation waveform screenshot |
| `README.md` | Project documentation |

## 5. Simulation Result

The simulation completed successfully with zero errors. The waveform demonstrates all four Universal Shift Register modes and the eight-state Johnson Counter sequence.

## Learning Outcomes

- Understanding sequential logic design
- Implementing shift register operations
- Understanding Johnson Counter feedback logic
- Writing Verilog testbenches
- Performing simulation and waveform analysis# week4-universal-shift-register-johnson-counter
Week 4 HDL project implementing a 4-bit Universal Shift Register with four operating modes and a 4-bit Johnson Ring Counter using Verilog HDL, with testbench verification and simulation waveforms.
