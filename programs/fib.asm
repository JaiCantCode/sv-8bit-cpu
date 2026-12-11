# Outputs the Fibonacci sequence until it no longer fits in 8 bits.

        LI   R1, 0              # a = 0
        LI   R2, 1              # b = 1

loop:   OUT  R1                 # print a
        ADD  R3, R1, R2         # t = a + b
        ADD  R1, R2, R0         # a = b
        BLT  R3, R2, last       # t < b means a + b overflowed past 255, so stop
        ADD  R2, R3, R0         # b = t
        JMP  loop

last:   OUT  R1                 # print the final number (233)
        HALT
