# UART Design: RTL to GDSII

## 1. Project Overview

This project focuses on the design and physical implementation of a Universal Asynchronous Receiver Transmitter (UART) using Verilog HDL.

The project involves designing a UART Transmitter (TX) and Receiver (RX), performing functional verification through simulation, logic synthesis, and physical design implementation.

The design flow progresses from RTL development to the generation of the final GDSII layout database using Cadence design tools.

## 2. Project Objectives

- To understand the UART serial communication protocol.
- To design UART Transmitter and Receiver modules using Verilog HDL.
- To verify the functionality through simulation and waveform analysis.
- To perform logic synthesis and analyze synthesis reports.
- To understand the ASIC physical design flow.
- To generate the final GDSII layout representation.

## 3. UART Architecture

The project consists of three main RTL modules:

- **UART Transmitter (TX):** Converts parallel data into serial data.
- **UART Receiver (RX):** Converts received serial data into parallel data.
- **UART Top Module:** Integrates the transmitter and receiver modules.

An internal loopback connection is used to connect the transmitter output to the receiver input for functional verification.

## 4. UART Frame Format

UART communication uses the following frame structure:

- Start Bit
- 8 Data Bits
- Stop Bit

The data is transmitted serially, with the least significant bit transmitted first.

## 5. Tools and Technologies

| Tool / Technology | Purpose |
| Verilog HDL | RTL design |
| Cadence Genus | Logic synthesis |
| Cadence Innovus | Physical design |
| Linux | Design environment |
| VCD waveform | Simulation analysis |

## 6. Project Directory Structure

```text
UART-RTL-to-GDSII/
│
├── RTL/
│   ├── uart_top.v
│   ├── uart_tx.v
│   └── uart_rx.v
│
├── Testbench/
│   └── uart_top_tb.v
│
├── Simulation/
│
├── Synthesis_Results/
│
├── Physical_Design_Results/
│
└── Documentation/
```

## 7. ASIC Design Flow

The project follows these implementation stages:

1. RTL Design using Verilog HDL
2. Functional Simulation and Verification
3. Logic Synthesis using Cadence Genus
4. Floorplanning
5. Power Planning
6. Placement
7. Clock Tree Synthesis (CTS)
8. Routing
9. Timing Analysis
10. GDSII Generation

## 8. Simulation and Verification

The UART design is verified using a Verilog testbench.

Simulation waveforms are analyzed to observe:

- Serial data transmission.
- Receiver data output.
- Busy and completion signals.
- Data validity.
- Functional behavior of the transmitter and receiver.

## 9. Synthesis and Physical Design Results

Synthesis is performed using Cadence Genus to obtain the synthesized design and analyze implementation reports.

Physical design is carried out using Cadence Innovus through floorplanning, power planning, placement, clock tree synthesis, and routing.

The repository includes screenshots of the synthesis reports, physical design stages, timing analysis, and final layout.

## 10. Learning Outcomes

- Understanding UART communication and serial data framing.
- RTL coding using Verilog HDL.
- Functional verification and waveform analysis.
- Understanding logic synthesis.
- Learning the ASIC physical design flow.
- Understanding the process of GDSII generation.

## 11. Conclusion

This academic mini-project provided practical exposure to the digital ASIC design flow, beginning with RTL development and progressing through functional verification, synthesis, and physical design.

It helped develop an understanding of how a digital design is transformed from a hardware description into a physical layout representation.

## 12. Acknowledgement

This project was completed as part of the academic mini-project in Electronics Engineering (VLSI Design and Technology).

We express our gratitude to our faculty guide, department, and institution for their guidance and support throughout the project.
