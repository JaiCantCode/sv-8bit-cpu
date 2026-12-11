#!/bin/bash
# usage: ./run_prog.sh programs/countdown.asm
# Assembles the program, then runs it on the CPU until HALT.
set -e
if [ -z "$1" ]; then
    echo "usage: ./run_prog.sh programs/<name>.asm"
    exit 1
fi
python3 tools/asm.py "$1"
mkdir -p sim
iverilog -g2012 -s program_runner -o sim/program_runner.vvp rtl/*.sv tools/program_runner.sv
vvp sim/program_runner.vvp +prog="${1%.asm}.hex"
