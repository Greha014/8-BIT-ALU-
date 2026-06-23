# 8-Bit Arithmetic Logic Unit (ALU)

## Overview
This project implements an 8-bit Arithmetic Logic Unit (ALU) using Verilog HDL. The ALU performs arithmetic and logical operations based on the select input.

## Features
- Addition
- Subtraction
- AND
- OR
- XOR
- NOT
- Left Shift
- Right Shift

## Inputs
| Signal | Width | Description |
|----------|----------|----------|
| A | 8-bit | Operand A |
| B | 8-bit | Operand B |
| sel | 3-bit | Operation Select |

## Outputs
| Signal | Width | Description |
|----------|----------|----------|
| Y | 8-bit | Result |
| carry | 1-bit | Carry Flag |

## Operation Table

| sel | Operation |
|------|-----------|
| 000 | A + B |
| 001 | A - B |
| 010 | A AND B |
| 011 | A OR B |
| 100 | A XOR B |
| 101 | NOT A |
| 110 | A << 1 |
| 111 | A >> 1 |

## Simulation Results

The design was verified using a Verilog testbench in Vivado Simulator.

### Sample Waveform
(Add waveform screenshot here)

## Tools Used
- Verilog HDL
- Xilinx Vivado

## Author
Greha Alle
