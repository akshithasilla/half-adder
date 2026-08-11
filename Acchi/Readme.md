This project implements a **Half Adder** using Verilog HDL.

A half adder is a combinational digital circuit that adds two single-bit binary numbers and produces two outputs:

* SUM
* CARRY

Logic Equations

text
SUM   = A XOR B
CARRY = A AND B

Truth Table

| A | B | SUM | CARRY |
| - | - | --- | ----- |
| 0 | 0 | 0   | 0     |
| 0 | 1 | 1   | 0     |
| 1 | 0 | 1   | 0     |
| 1 | 1 | 0   | 1     |


Files

half_adder.v

Contains the main Half Adder design.

half_adder_tb.v

Contains the testbench used to verify all four possible input combinations.

Working

The Half Adder uses two logic operations:

* XOR gate for the SUM output
* AND gate for the CARRY output

text
A XOR SUM

B

A AND CARRY
B 

Simulation Using Icarus Verilog

Compile the Verilog files:

bash
iverilog -o half_adder_sim half_adder.v half_adder_tb.v

Run the simulation:

bash
vvp half_adder_sim

Waveform

The testbench generates:

text
half_adder.vcd

To view the waveform using GTKWave:

bash
gtkwave half_adder.vcd

Applications

Half adders are basic building blocks used in:

* Digital computers
* Arithmetic circuits
* ALUs
* Binary addition circuits
* Full adders
* Digital logic design
* FPGA and VLSI design

Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* Git
* GitHub

Author

**Akshitha**