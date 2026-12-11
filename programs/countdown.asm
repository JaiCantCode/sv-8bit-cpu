# countdown.asm
# Outputs 3, 2, 1, then 42, then halts.
# Expected OUT values: 3 2 1 42

        LI   R1, 3          # counter
loop:   OUT  R1             # show the counter
        ADDI R1, R1, -1     # counter -= 1
        BNE  R1, R0, loop   # repeat until counter == 0

        LI   R2, 42
        OUT  R2             # final value
        HALT
