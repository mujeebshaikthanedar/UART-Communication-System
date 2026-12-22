# UART Communication System Using Verilog HDL

## Overview
A UART (Universal Asynchronous Receiver Transmitter) communication system designed using Verilog HDL. The project implements serial data transmission and reception using finite state machines (FSMs).

## Features
- UART Transmitter (TX)
- UART Receiver (RX)
- 8-bit serial data transmission
- LSB-first data transmission
- Start and stop bit handling
- TX-RX loopback testing
- Framing error detection logic

## Tools Used
- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code

## Project Structure
```text
UART-Communication-System/
├── rtl/
│   ├── uart_tx.v
│   └── uart_rx.v
├── testbench/
│   └── uart_loopback_tb.v
├── docs/
│   └── waveform.png
└── README.md
```

## Simulation Results

Five test cases were used:

| Input Data | Expected Output |
|---|---|
| 0x41 | 0x41 |
| 0x55 | 0x55 |
| 0xA3 | 0xA3 |
| 0xFF | 0xFF |
| 0x00 | 0x00 |

Result: 5/5 loopback tests passed.

## How to Run

Compile:
```bash
iverilog -g2012 -o uart_loopback_sim uart_tx.v uart_rx.v uart_loopback_tb.v
```

Run:
```bash
vvp uart_loopback_sim
```

View waveform:
```bash
gtkwave uart_loopback.vcd
```

## Learning Outcomes
- FSM-based digital design
- Serial communication protocols
- Verilog RTL development
- Digital simulation and debugging
- Testbench development and waveform analysis

## Author
ECE Undergraduate Student