# VLSI_Inverter_Design
This project implements the design of a CMOS inverter using open-source EDA tools, OpenLane, and the SkyWater 130 nm PDK.

# 📚 Table of Contents
1. [Overview](#1-overview)
2. [Tools](#2-tools)
3. [How to Run](#3-how-to-run)
3. [Results](#4-results)

---

# 1. Overview
This project focuses on the complete design flow of a CMOS inverter, covering both custom and digital physical design approaches. The inverter schematic is designed using Xschem and its layout is implemented in Magic VLSI, followed by LVS verification to ensure schematic–layout consistency. Functional verification is performed through testbench simulations.

In addition, the project includes a Verilog-based inverter design, which is synthesized and automatically converted into a physical layout using the OpenLane digital design flow, enabling a comparison between full-custom and automated digital implementation methodologies.

---
# 2. Tools
| Tool | Function | Status |
|------|----------|--------|
| **Xschem** | Schematic capture & netlist generation | ✅ Core |
| **Ngspice** | SPICE simulator | ✅ Core |
| **Magic** | VLSI layout editor | ✅ Core |
| **Netgen** | LVS (Layout vs. Schematic) | ✅ Core |
| **Irsim** | Digital Simulator | ✅ Core |
| **Docker** | Container platform | ✅ Core |
| **KLayout** | Layout viewer | ✅ Core |
---

# 3. How to Run

The execution flow for this project is identical to the one described in the following repository:
🔗 [Repo](https://github.com/diices-ub/VLSI-Tools-Instalation-Guide)

Please follow the instructions provided there to reproduce the results.

---
# 4. Results

## 4.1 Manual Layout Inverter
This figure shows the **full-custom CMOS inverter layout** designed using **Magic VLSI**. 
The layout is manually drawn based on the schematic implementation, with careful placement 
of NMOS and PMOS devices, power routing, and signal interconnections. Layout verification 
is performed to ensure **DRC compliance** and **LVS consistency** with the schematic design.

![Manual_Layout](Assets/Layout_inverter.png)


## 4.2 Simulation Schematic vs Layout Inverter
This figure compares the **transient simulation results** of the inverter obtained from the 
**schematic-level netlist** and the **post-layout extracted netlist** using **Ngspice**. 
Both waveforms demonstrate correct logic inversion behavior. Minor differences in rise/fall 
times and propagation delay are observed in the layout simulation due to **parasitic 
capacitances and resistances** introduced during layout extraction, confirming realistic 
physical effects.

![manual_simulation](Assets/analog_inverter_simulation.png)


## 4.3 OpenLane Layout Inverter
This figure presents the **automatically generated inverter layout** produced through the 
**OpenLane digital design flow**. The layout is synthesized from a Verilog description and 
physically implemented using standard-cell–based placement and routing. The final layout is 
viewed and inspected using **KLayout**, demonstrating an automated RTL-to-GDS workflow.

![OpenLane_Layout](Assets/klayout_inverter.png)

## 4.4 Irsim Simulation Inverter from OpenLane
This simulation shows the **digital-level functional verification** of the inverter generated 
through the **OpenLane flow** using **IRSIM**. The waveform confirms correct logical inversion 
between input and output signals, validating the functionality of the synthesized standard-cell–
based design without considering analog effects.

![simulation_irsim](Assets/Digital_Inverter_Simulation_irsim.png)


## 4.5 Ngspice Simulation Inverter from OpenLane
This figure presents the **transistor-level Ngspice simulation** of the inverter generated from 
the **OpenLane layout**. Unlike the IRSIM result, this simulation captures **analog behavior** 
such as finite rise/fall times, propagation delay, and voltage transitions affected by device 
models and parasitic elements, providing a more realistic representation of circuit performance.

![simulationNgspice](Assets/Digital_Inverter_Simulation_Spice.png)

--- 

<div align="center">

THANK YOU

</div>