# sv-8bit-cpu

A small 8-bit CPU I built in SystemVerilog. It has its own 16-instruction ISA, a Python assembler, and a bunch of testbenches. Every instruction runs in one clock cycle.

You write a program in assembly, assemble it, and the CPU runs it:

```asm
# countdown.asm
        LI   R1, 3
loop:   OUT  R1
        ADDI R1, R1, -1
        BNE  R1, R0, loop
        LI   R2, 42
        OUT  R2
        HALT
```

```
$ ./run_prog.sh programs/countdown.asm
Assembled 7 instructions -> programs/countdown.hex
OUT: 3
OUT: 2
OUT: 1
OUT: 42
Halted at pc = 6
```

## What it has

- 8-bit data, 4 registers (R0–R3), 16-bit instructions
- 256 words of instruction memory and 256 bytes of data memory
- ALU ops, shifts, 8-bit constants, signed add-immediate
- Loads and stores
- `BEQ`, `BNE` and `BLT` branches that can reach any address
- Subroutine calls with `JAL` / `JR`
- An output port (`OUT`) and a real `HALT`
- An assembler with labels and actual error messages

## Instructions

Registers are `R0`–`R3`. Branches compare the first register to the second.

| Opcode | Instruction | What it does |
|---|---|---|
| `0000` | `NOP` | nothing |
| `0001` | `ADD/SUB/AND/OR/XOR rd, rs1, rs2` | `rd = rs1 op rs2` |
| `0001` | `NOT rd, rs1` | `rd = ~rs1` |
| `0010` | `LI rd, imm` | `rd = imm` (0–255) |
| `0011` | `JAL rd, target` | `rd = PC + 1`, jump to target |
| `0100` | `JR rs` | jump to the address in `rs` |
| `0101` | `BNE rs1, rs2, target` | jump if not equal |
| `0110` | `LOAD rd, [base+off]` | `rd = mem[base + off]` |
| `0111` | `STORE src, [base+off]` | `mem[base + off] = src` |
| `1000` | `JMP target` | jump |
| `1001` | `BEQ rs1, rs2, target` | jump if equal |
| `1010` | `BLT rs1, rs2, target` | jump if `rs1 < rs2` (unsigned) |
| `1011` | `SHL rd, rs1, n` | `rd = rs1 << n` (0–7) |
| `1100` | `SHR rd, rs1, n` | `rd = rs1 >> n` (0–7) |
| `1101` | `ADDI rd, rs1, imm` | `rd = rs1 + imm` (−32 to 31) |
| `1110` | `OUT rs` | send `rs` to the output port |
| `1111` | `HALT` | stop |

The ALU ops all share opcode `0001`, and the low 3 bits pick which one (`000` ADD through `101` NOT).

## Running it

You need [Icarus Verilog](https://steveicarus.github.io/iverilog/) (I use version 12) and Python 3.10+.

Run a program (assembles it, then runs it on the CPU until `HALT`):
```bash
./run_prog.sh programs/countdown.asm
```

To write your own, make a `.asm` file in `programs/` and run it the same way. Anything it sends to `OUT` gets printed. If it never hits `HALT`, it times out after 10,000 cycles.

Run one of the hardware testbenches:
```bash
./run.sh cpu_top_tb12
```

Icarus prints some `sorry: constant selects...` lines while compiling. Those are just a simulator quirk and don't affect anything.

## Example programs

| Program | What it does |
|---|---|
| `programs/countdown.asm` | counts down 3, 2, 1, then outputs 42 |
| `programs/fib.asm` | prints the Fibonacci sequence up to 233, the last one that fits in 8 bits |

A couple of tricks they use, since there's no `MOV` and no overflow flag:
- `ADD R1, R2, R0` copies R2 into R1, because R0 is never written and stays 0
- after `t = a + b`, if `t < b` the add wrapped past 255 (that's how `fib.asm` knows when to stop)

## Layout

```
rtl/        the CPU
tb/         testbenches
tools/      asm.py (the assembler) and program_runner.sv (runs a .hex on the CPU)
programs/   assembly programs + their .hex output
run_prog.sh assembles and runs a program
run.sh      compiles and runs one testbench
```
