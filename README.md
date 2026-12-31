# Complete ASIC Design Flow: Labs and Assignments

I am learning digital IC design, from Verilog RTL through to layout. This repository holds my lab and assignment work for the Udemy course [Complete ASIC Design Flow: VLSI From Idea to Silicon](https://www.udemy.com/course/complete-digital-ic-design-flow-from-concept-to-silicon/) by Electronics Zone.

**Status:** in progress. The work so far is Verilog design and simulation, RTL Scripting, and I will add to it as I move through the course.

## Course Topics

| Stage | Topics |
|---|---|
| Fundamentals | Digital circuit design |
| RTL design | Verilog HDL, testbenches, simulation |
| Scripting | Tcl for EDA tools and design constraints |
| Timing | Static timing analysis |
| Power | Low-power design techniques |
| Synthesis | Converting RTL to a gate-level netlist |
| Multi-clock design | Clock domain crossing, FIFO design |
| Testability | Design for test (DFT) |
| Verification | Formal verification |
| Physical design | Layout through to GDSII |
| Project | UART |

## Design Flow

Specification → RTL Design → Simulation → Synthesis → DFT → Formal Verification → Physical Design → GDSII

Static timing analysis is repeated at several stages of the flow.

## Repository Structure

- **Labs:** guided exercises on individual topics
- **Assignments:** designs written from a specification, such as a loadable up/down counter and a 16-bit ALU

Each folder holds the files for one lab or assignment.

## Languages and Tools

- **Verilog HDL** for design and testbenches
- **Tcl** for scripting
- **Questa** for simulation

## Running a Simulation

1. Open Questa and change to the folder of the design.
2. Create the library: `vlib work`
3. Compile the source files and testbench: `vlog *.v`
4. Load the testbench: `vsim -voptargs=+acc work.<testbench_name>`
5. Add the waveforms and run: `add wave -r /*`, then `run -all`

## Credits

The course, its lab briefs and any starter files belong to the course instructor. This is a personal learning repository and is not affiliated with Udemy or the instructor. If you are taking the course too, try each exercise yourself before looking at my solutions.
