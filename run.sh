#!/bin/bash
# usage: ./run.sh cpu_top_tb8
set -e
mkdir -p sim
iverilog -g2012 -s "$1" -o "sim/$1.vvp" rtl/*.sv "tb/$1.sv"
vvp "sim/$1.vvp"
