# Labrynt

A personal project for building FPGA designs from reusable SystemVerilog modules and verifying them in simulation.

### Purpose

The goal is to build an open-source compiler that turns a configuration into SystemVerilog wiring for a stack of operations.

### Hamming distance example

`extremum.sv` takes five 8-bit process signatures and computes the Hamming distance between each adjacent pair. It reports the minimum and maximum distances and their zero-based pair indices. If multiple pairs tie, it returns the first index.

To run the testbench with Icarus Verilog, run this from the repository root:

```bash
iverilog -g2012 -s extremum_tb -o /tmp/extremum_sim \
  operations/{popcount,hamming_distance}.sv configs/{extremum,extremum_tb}.sv \
  && vvp /tmp/extremum_sim
```