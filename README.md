# 8-bit UART Protocol with Parity

Implementation of Universal Asynchronous Receiver-Transmitter (UART) protocol in Verilog, featuring 8-bit data transmission, even parity error detection, and configurable baud rate generation.
## Overview

This project implements a full-duplex UART communication system that enables serial data transmission between devices. The design includes separate transmitter and receiver modules, integrated with a baud rate generator for synchronized communication.

## Features

- **8-bit Data Transmission**: Parallel-to-serial conversion for transmitter and serial-to-parallel for receiver
- **Even Parity Bit**: Built-in error detection mechanism to verify data integrity
- **Baud Rate Generator**: Configurable clock division for standard baud rates
- **State Machine Architecture**: FSM-based design for both TX and RX modules
- **Full-duplex Communication**: Simultaneous transmission and reception capability
- **Busy Flag Signaling**: Real-time status indication for ongoing operations

## Block Diagram

![UART Block Diagram](uartblock.png)


## Design Parameters

- **Clock Frequency**: Configurable based on baud rate requirements
- **Baud Rate**: Set by baud rate generator (9600)
- **Data Width**: 8 bits (configurable)
- **Parity Type**: Even parity (modifiable to odd parity if needed)


## Protocol Specifications

### Frame Format
- **Start Bit**: 1 bit (logic LOW)
- **Data Bits**: 8 bits (LSB first)
- **Parity Bit**: 1 bit (even parity)
- **Stop Bit**: 1 bit (logic HIGH)

**Total Frame**: 11 bits per transmission

### Parity Calculation
Even parity is implemented using XOR reduction of all 8 data bits. The parity bit is set to make the total number of '1's (including the parity bit) even.


## Module Descriptions

### 1. UART Transmitter 
Converts 8-bit parallel data to serial format with the following states:
- **IDLE**: Waits for write enable signal
- **START**: Transmits start bit (0)
- **DATA**: Transmits 8 data bits sequentially
- **PARITY**: Transmits calculated parity bit
- **STOP**: Transmits stop bit (1)


### 2. UART Receiver
Converts serial data to 8-bit parallel format with the following states:
- **IDLE**: Monitors line for start bit
- **START**: Detects start bit
- **DATA**: Receives 8 data bits sequentially
- **PARITY**: Captures parity bit
- **STOP**: Validates stop bit

### 3. Baud Rate Generator 
Generates synchronized enable signals for transmitter and receiver based on system clock and desired baud rate.

### 4. UART Top Module 
Integrates all components into a complete UART system with internal connections between TX, RX, and baud rate generator modules.

## State Machine Design

Both transmitter and receiver utilize 5-state finite state machines:
- `3'b000`: IDLE
- `3'b001`: START
- `3'b010`: DATA
- `3'b011`: STOP
- `3'b100`: PARITY


## Simulation and Testing

### Transmitter Testbench
The transmitter testbench verifies:
- Reset functionality
- Data loading and transmission sequence
- Start, data, parity, and stop bit generation
- Busy flag operation

### Receiver Testbench
The receiver testbench validates:
- Start bit detection
- Serial-to-parallel data conversion
- Parity bit capture
- Stop bit recognition
- Output data integrity

## Simulation Results

### Transmitter Waveform
![TX Simulation Waveform](Tx_wave.png)

### Receiver Waveform
![RX Simulation Waveform](Rx_wave.png)



## 📚 EDA TOOLS
- **ModelSim/QuestaSim** — Industry standard simulator (used)
- **Icarus Verilog** — Open-source simulation option
- **GTKWave** — Waveform viewer (for Icarus)
- **Xilinx Vivado** — For FPGA synthesis (optional)

---

## 🧩 References & Resources
- _Understanding UART Communication_ — Analog Devices  
- _UART Interface Fundamentals_ — Microchip Developer Help  
- _Serial Communication Protocols (UART, SPI, I2C)_ — Texas Instruments  
- _ModelSim User Manual_ — Intel / Siemens EDA Documentation  


---

**Note**: Ensure the baud rate generator module is implemented according to your target clock frequency and desired baud rate before synthesizing the complete system.
