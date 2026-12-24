# UART Design: RTL to GDSII

## Project Overview

This project presents the design and implementation of a Universal Asynchronous Receiver Transmitter (UART) using Verilog HDL, following the RTL-to-GDSII design flow.

The design integrates UART Transmitter (TX) and Receiver (RX) modules with an internal loopback connection. Functional verification is performed through simulation, followed by logic synthesis using Cadence Genus and physical design implementation using Cadence Innovus.

The project demonstrates the major stages involved in converting RTL code into a physical layout database (GDSII).

## Project Objectives

- Design UART transmitter and receiver using Verilog HDL.
- Understand UART serial communication and frame format.
- Develop and verify RTL using a testbench.
- Perform functional simulation and waveform analysis.
- Synthesize the RTL design using Cadence Genus.
- Perform physical design using Cadence Innovus.
- Generate the final GDSII layout database.

## UART Architecture

The design consists of three main RTL modules:

- `uart_top.v` – Top-level module integrating transmitter and receiver.
- `uart_tx.v` – UART transmitter module.
- `uart_rx.v` – UART receiver module.

The transmitter converts parallel input data into serial data. The receiver receives the serial data and converts it back into parallel data.

An internal loopback connection is used to connect the transmitter output to the receiver input.

### UART Block Diagram

![UART Block Diagram](Documentation/UART%20BLOCK%20DIAGRAM.png)

## UART Frame Format

UART communication uses asynchronous serial data transmission.

The frame consists of:

- 1 Start bit (logic 0)
- 8 Data bits (LSB first)
- 1 Stop bit (logic 1)

**Frame structure:**

`START | D0 | D1 | D2 | D3 | D4 | D5 | D6 | D7 | STOP`

## Tools and Technologies

| Tool / Technology | Purpose |
| Verilog HDL | RTL design |
| Cadence NCLaunch | Simulation |
| Cadence Genus | Logic synthesis |
| Cadence Innovus | Physical design |
| GTKWave | Waveform analysis |
| GDSII | Final layout database format |

## Repository Structure

```text
UART-RTL-TO-GDSII/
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
│   └── uart_waveform.png
│
├── Synthesis_Results/
│   ├── Schematic.png
│   ├── synthesis_area.png
│   ├── synthesis_gates.png
│   ├── synthesis_power.png
│   └── synthesis_timing.png
│
├── Physical_Design_Results/
│   ├── floorplan.png
│   ├── endcaps_welltaps.png
│   ├── power_rings.png
│   ├── power_stripes.png
│   ├── placement.png
│   ├── cts_clock_tree.png
│   ├── post_cts_optimization.png
│   ├── special_routing.png
│   ├── post_route_design.png
│   └── final_gdsii_layout.png
│
├── Documentation/
│   └── uart_block_diagram.png
│
└── README.md
```

## Functional Simulation

The UART design is verified using a Verilog testbench.

The simulation checks the transmission and reception of serial data through the internal loopback connection.

The waveform is used to observe important signals such as:

- `clk`
- `reset_n`
- `start`
- `tx`
- `busy`
- `done`
- `data_out`
- `data_valid`
- `framing_error`

### Simulation Waveform

![Simulation Waveform](Documentation/Simulation%20Waveform.png)

## Logic Synthesis – Cadence Genus

RTL synthesis converts the Verilog design into a gate-level netlist using the target technology library.

The synthesis stage includes:
- RTL elaboration and synthesis.
- Technology mapping.
- Area analysis.
- Power analysis.
- Timing analysis.
- Gate-level schematic inspection.

### Synthesis Schematic

![Synthesis Schematic](Synthesis_results/Schematic.png)

### Synthesis Reports

**Area Report**

![Synthesis Area](Synthesis_results/synthesis_area.png)

**Gate Report**

![Synthesis Gates](Synthesis_results/synthesis_gates.png)

**Power Report**

![Synthesis Power](Synthesis_results/synthesis_power.png)

**Timing Report**

![Synthesis Timing](Synthesis_results/synthesis_timing.png)

## Physical Design Results

### Floorplanning

![Floorplanning](Physical%20design%20results/Floorplanning.png)

### Flipped Standard Cell Rows

![Flipped Standard Cell Rows](Physical%20design%20results/Flipped%20Standard%20Cell%20Rows.png)

### Adding End Caps and Well Taps

![Adding End Caps and Well Taps](Physical%20design%20results/Adding%20End%20caps%20%26%20Well%20taps.png)

### Adding Stripes

![Adding Stripes](Physical%20design%20results/Adding%20Stripes.png)

### Adding Rings

![Adding Rings](Physical%20design%20results/Adding%20rings.png)

### Placement

![Placement](Physical%20design%20results/placement.png)

### Optimized Design

![Optimized Design](Physical%20design%20results/Optimised%20design.png)

### Optimized Report

![Optimized Report](Physical%20design%20results/Optimized%20report.png)

### Post CTS Optimization

![Post CTS Optimization](Physical%20design%20results/Post%20CTS%20Optimization.png)

### CTS Clock Tree Debugger

![CTS Clock Tree Debugger](Physical%20design%20results/CTS%20Clock%20tree%20debugger.png)

### Post CTS Optimized Report

![Post CTS Optimized Report](Physical%20design%20results/Post%20CTS%20optimized%20report.png)

### Special Route

![Special Route](Physical%20design%20results/Special%20Route.png)

### Post Route Design

![Post Route Design](Physical%20design%20results/PostRoute%20design.png)

### Design GDSII

![Design GDSII](Physical%20design%20results/Design%20GDSII.png)

### Final GDSII Saving

![Final Saving GDSII](Physical%20design%20results/Final%20saving%20GDSII.png)

### Layer Visibility

![Layer Visibility](Physical%20design%20results/layer%20Visibility.png)

### Timing Reports

![Timing Report Pre CTS](Physical%20design%20results/Timing%20report%20prects.png)

![Hold Timing Report Post CTS](Physical%20design%20results/hold%20timing%20report%20postcts.png)

### Area Reports

![Area Report Pre CTS](Physical%20design%20results/area%20report%20prects.png)

![Area Report Post CTS](Physical%20design%20results/report%20area%20post%20cts.png)

![Area Report Post Route](Physical%20design%20results/area%20report%20postroute.png)

### Power Reports

![Power Report Post CTS](Physical%20design%20results/report%20power%20postcts.png)

![Power Report Post Route](Physical%20design%20results/report%20power%20postroute.png)

## Learning Outcomes

Through this project, the following concepts were explored:

- UART serial communication.
- RTL design using Verilog HDL.
- Finite State Machine (FSM) implementation.
- Functional simulation and waveform analysis.
- Logic synthesis and technology mapping.
- Area, power and timing analysis.
- ASIC physical design stages.
- GDSII layout generation.

### Project Report

[View Mini Project Report](Documentation/Mini%20project%20report.pdf)

## Conclusion

The UART design was developed using Verilog HDL and verified through functional simulation. The RTL design was synthesized using Cadence Genus and implemented through the physical design flow using Cadence Innovus.

The project provided practical exposure to the ASIC design flow, from RTL development to final GDSII database generation.

**Note:** GDSII generation represents completion of the physical design implementation stage. It does not imply silicon fabrication or post-silicon validation.
