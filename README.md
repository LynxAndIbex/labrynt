# Labrynt

A personal project creating FPGA configs and respective testbenches to validate configs.

### Purpose

Open-source, general purpose compiler for multi-operation FPGA stacks.

The most recent contribution was `extremum.sv`, which currently tracks the maximum and minimum hamming distance between two processes when given a series of processes.

To run extremum_tb.sv, use Icarus Verilog. Here's the exact command, which runs extremum and its underlying file hamming_distance:

iverilog -g2012 -s extremum_tb -o /tmp/extremum_sim \
operations/{popcount,hamming_distance}.sv configs/{extremum,extremum_tb}.sv \
&& vvp /tmp/extremum_sim