Smart Parking Slot Controller Using Verilog RTL

Author: Arigela Bhanu Prakash

Project Overview

The Smart Parking Slot Controller is a beginner-level digital design project developed using Verilog HDL. The system manages a parking area with 4 parking slots and tracks the number of occupied and available slots based on vehicle entry and exit signals.

The controller also generates a full status signal when all four parking slots are occupied.

The project was designed, simulated, and functionally verified using the EcrionX Online Verilog Simulator with a dedicated Verilog testbench.

Objectives

Design a 4-slot parking management system using Verilog HDL.

Track vehicles entering and leaving the parking area.

Maintain the number of occupied slots.

Calculate the number of available slots.

Generate a full-status indication.

Verify the RTL functionality through simulation.


Features

4 parking slots

Vehicle entry detection

Vehicle exit detection

Occupied-slot counter

Available-slot calculation

Parking-full indication

Active-low reset

Clock-based sequential logic

Combinational output logic

RTL design using Verilog HDL

Dedicated verification testbench

Functional simulation


Inputs

Signal	Description

clk	System clock
reset	Active-low reset
entry_sensor	Indicates a vehicle entering
exit_sensor	Indicates a vehicle exiting


Outputs

Signal	Description

occupied_slots	Number of occupied parking slots
available_slots	Number of available parking slots
full	Indicates whether all 4 parking slots are occupied


Working Principle

The parking controller starts with all four slots available after reset.

When a vehicle enters the parking area, the occupied-slot count increases by one, provided the parking area is not already full.

When a vehicle exits, the occupied-slot count decreases by one, provided at least one vehicle is present.

The available slots are calculated using:

Available Slots = 4 - Occupied Slots

When all four slots are occupied:

full = 1

Otherwise:

full = 0

The design prevents the occupied-slot count from exceeding 4 or going below 0.

Example Operation

Condition	Occupied Slots	Available Slots	Full

Reset	0	4	0
Vehicle 1 enters	1	3	0
Vehicle 2 enters	2	2	0
Vehicle 3 enters	3	1	0
Vehicle 4 enters	4	0	1
Vehicle exits	3	1	0


Expected occupied-slot sequence:

0 → 1 → 2 → 3 → 4 → 3

Technologies Used

Hardware Description Language

Verilog HDL


Design Concepts

RTL (Register Transfer Level) Design

Digital Logic Design

Sequential Logic

Combinational Logic

Counters

Clock Logic

Active-Low Reset

Sensor-Based Control Logic


Verification

Verilog Testbench

Functional Verification

RTL Simulation

Waveform Analysis

$monitor Simulation Output


Tools

EcrionX Online Verilog Simulator — Used for RTL coding, compilation, simulation, and functional verification

GitHub — Used for source-code hosting and project documentation


Project Files

smart-parking-slot-controller/
│
├── smart_parking_controller.v
├── smart_parking_controller_tb.v
└── README.md

smart_parking_controller.v

Contains the main RTL design, including:

Reset logic

Vehicle entry and exit control

Occupied-slot counter

Available-slot calculation

Full-status detection


smart_parking_controller_tb.v

Contains the Verilog testbench used to:

Generate the clock

Apply and release reset

Simulate vehicle entry

Simulate vehicle exit

Test the 4-slot capacity

Observe the output signals

Verify the expected functionality


Verification

The RTL design was functionally verified using a dedicated Verilog testbench in the EcrionX Online Verilog Simulator.

The following conditions were tested:

Initial reset

Vehicle entry

Multiple vehicle entries

Maximum capacity of 4 slots

Vehicle exit

Available-slot calculation

Full-status detection

Recovery from the full condition


The simulation verified the expected sequence:

Reset
  ↓
0 occupied / 4 available
  ↓
Vehicle enters
  ↓
1 occupied / 3 available
  ↓
Vehicle enters
  ↓
2 occupied / 2 available
  ↓
Vehicle enters
  ↓
3 occupied / 1 available
  ↓
Vehicle enters
  ↓
4 occupied / 0 available / FULL
  ↓
Vehicle exits
  ↓
3 occupied / 1 available

Skills Demonstrated

Verilog HDL

RTL Design

Digital Logic Design

Sequential Circuit Design

Combinational Logic

Counter Design

Clock and Reset Handling

Sensor-Based Control

Testbench Development

Functional Verification

RTL Simulation

Waveform Analysis

GitHub Project Documentation


Author

Arigela Bhanu Prakash

Degree: B.Tech — Electronics and Communication Engineering
Domain: Digital Design / RTL / VLSI
Project Level: Beginner
Hardware Description Language: Verilog HDL
Simulation Tool: EcrionX Online Verilog Simulator
