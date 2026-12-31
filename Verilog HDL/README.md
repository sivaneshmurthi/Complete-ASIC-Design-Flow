# Complete ASIC Design Flow: Labs and Assignments

I am learning digital IC design, from Verilog RTL through to layout. This repository holds my lab and assignment work for the Udemy course [Complete ASIC Design Flow: VLSI From Idea to Silicon](https://www.udemy.com/course/complete-digital-ic-design-flow-from-concept-to-silicon/) by Electronics Zone.

**Status:** in progress. The work so far is Verilog design and simulation, and I will add to it as I move through the course.

## Assignments

| Folder | What it contains |
|---|---|
| [Assignment - 1](Assignment%20-%201/) | _Description to be added_ |
| [Assignment - 2](Assignment%20-%202/) | 5-bit loadable up/down counter |
| [Assignment - 3](Assignment%20-%203/) | 16-bit ALU written as a single module |
| [Assignment - 4.0](Assignment%20-%204.0/) | 16-bit signed ALU split into separate units |
| [Assignment - 4.1](Assignment%20-%204.1/) | _Description to be added_ |
| [Assignment - 5.0](Assignment%20-%205.0/) | _Description to be added_ |
| [Assignment - 5.1](Assignment%20-%205.1/) | _Description to be added_ |

## Labs

| Folder | What it contains |
|---|---|
| [Lab 1](Lab%201/) | _Description to be added_ |
| [Lab 2](Lab%202/) | _Description to be added_ |
| [Lab 3](Lab%203/) | _Description to be added_ |
| [Lab 3.1](Lab%203.1/) | _Description to be added_ |
| [Lab 4.1](Lab%204.1/) | _Description to be added_ |
| [Lab 4.2](Lab%204.2/) | _Description to be added_ |
| [Lab 5.0](Lab%205.0/) | _Description to be added_ |
| [Lab 5.1](Lab%205.1/) | _Description to be added_ |
| [Lab 5.2](Lab%205.2/) | _Description to be added_ |

## Design notes

### Up/down counter (Assignment 2)

- Loads a 5-bit value, then counts up or down on each rising clock edge.
- Load has the highest priority, then down, then up.
- Counting stops at 0 and 31 instead of wrapping around. The `low` and `high` outputs mark those limits.
- The testbench checks 9 cases, covering loading, priority and both limits.

### Single-module ALU (Assignment 3)

- Takes two unsigned 16-bit operands and a 4-bit function code.
- Performs arithmetic, logic, comparison and shift operations in one `case` statement.
- Registers the result on the clock edge, and has a flag for each type of operation plus a carry flag.

### Hierarchical signed ALU (Assignment 4.0)

`ALU_TOP` connects a decoder to four units. The upper two bits of `ALU_FUN` choose the unit and the lower two bits choose the operation. Outputs are registered, with an active-low asynchronous reset.

| `ALU_FUN[3:2]` | Unit | `00` | `01` | `10` | `11` |
|---|---|---|---|---|---|
| `00` | `ARITHMETIC_UNIT` | A + B | A - B | A * B | A / B |
| `01` | `LOGIC_UNIT` | AND | OR | NAND | NOR |
| `10` | `CMP_UNIT` | No operation | A = B gives 1 | A > B gives 2 | A < B gives 3 |
| `11` | `SHIFT_UNIT` | A >> 1 | A << 1 | B >> 1 | B << 1 |

The testbench has 28 cases, including every sign combination for the arithmetic operations.

## Running a simulation

I use Questa. For the hierarchical ALU, change to its folder in the Questa transcript and run:

```tcl
vlib work
vlog -timescale 1us/1us Decoder.v ARITHMETIC_UNIT.v LOGIC_UNIT.v CMP_UNIT.v SHIFT_UNIT.v ALU_TOP.v ALU_TOP_tb.v
vsim -voptargs=+acc work.ALU_TOP_tb
add wave -r /*
run -all
```

With the free [Icarus Verilog](https://github.com/steveicarus/iverilog) simulator, run this in the same folder:

```sh
iverilog -g2005 -o alu_sim *.v
vvp -n alu_sim
```

For another design, use its own source files and testbench name. Each testbench prints whether its cases passed or failed.

## Course topics

1. Digital circuit fundamentals
2. Verilog HDL (**my work so far**)
3. Tcl scripting for constraints
4. Static timing analysis
5. Low-power design
6. UART project
7. Logic synthesis
8. Clock domain crossing and FIFO design
9. Design for test (DFT)
10. Formal verification
11. Physical design, through to GDSII

## Credits

The course, its lab briefs and any starter files belong to the course instructor. This is a personal learning repository and is not affiliated with Udemy or the instructor. If you are taking the course too, try each exercise yourself before looking at my solutions.
