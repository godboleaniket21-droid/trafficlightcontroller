# Traffic Light Controller using Verilog HDL

## Project Overview

This project implements a **Traffic Light Controller using Verilog HDL** based on a Finite State Machine (FSM).

The controller manages three traffic light signals — Red, Green, and Yellow — in a predefined sequence. The state transitions are controlled by a clock signal, ensuring systematic and synchronized operation.

## Features

- FSM-based traffic light control.
- Three operating states: Red, Green, and Yellow.
- Clock-driven state transitions.
- Combinational output logic.
- Sequential state transition logic.
- Testbench-based functional verification.
- Waveform analysis using EPWave.

## State Transition Sequence

```text
       RED (100)
           |
           v
      GREEN (010)
           |
           v
      YELLOW (001)
           |
           v
       RED (100)
```

The sequence repeats continuously with every positive clock edge.

## State Table

| State | Light | Output |
|---|---|---|
| S0 | Red | 100 |
| S1 | Green | 010 |
| S2 | Yellow | 001 |

## Design Architecture

The project consists of two main components:

### 1. Design Module (`design.sv`)
- Defines traffic light output signals.
- Implements FSM states.
- Uses a combinational block to control light outputs.
- Uses a sequential block for state transitions.

### 2. Testbench (`testbench.sv`)
- Generates the clock signal.
- Instantiates the traffic light controller.
- Monitors output signal changes.
- Generates VCD waveform files for verification.

## Simulation and Verification

The design is simulated using **Icarus Verilog** and verified through **EPWave**.

### Verification Signals

- `clk` – Clock signal.
- `state` – Current FSM state.
- `light[2:0]` – Traffic light output.

### Expected Simulation Results

| Time Units | State | Light Output |
|---|---|---|
| 0 | S0 | 100 |
| 10 | S1 | 010 |
| 20 | S2 | 001 |
| 30 | S0 | 100 |
| 40 | S1 | 010 |
| 50 | S2 | 001 |

## Tools and Technologies

- Verilog HDL
- Icarus Verilog
- EDA Playground
- EPWave
- GTKWave

## How to Run

Compile the design and testbench:

```bash
iverilog -g2012 -o sim design.sv testbench.sv
```

Run simulation:

```bash
vvp sim
```

Open waveform:

```bash
gtkwave dump.vcd
```

Alternatively, run the project directly on EDA Playground using Icarus Verilog and EPWave.

## Key Learning Outcomes

- Understanding Finite State Machines (FSM).
- Designing combinational and sequential logic.
- Understanding clock-based state transitions.
- Writing Verilog testbenches.
- Performing RTL simulation and waveform verification.

## Project Structure

```text
Traffic-Light-Controller/
│
├── design.sv
├── testbench.sv
├── dump.vcd
└── README.md
```

## Author

**Aniket Godbole**

Electronics and Telecommunication Engineering

---

*This project demonstrates FSM-based digital design and simulation-driven functional verification using Verilog HDL.*
