module cpu_top_tb14;
    logic clk;
    logic rst;
    logic halted;
    logic out_valid;
    logic [7:0] out_data;

    cpu_top dut (
        .clk      (clk),
        .rst      (rst),
        .halted   (halted),
        .out_valid(out_valid),
        .out_data (out_data)
    );

    always #5 clk = ~clk;

    always @(posedge clk) if (out_valid) $display("OUT: %0d", out_data);

    initial begin
        clk = 0;
        rst = 0;
        #1;

        // 0: LI   R1, 3          | counter
        // 1: OUT  R1             | output 3, 2, 1
        // 2: ADDI R1, R1, -1
        // 3: BNE  R1, R0, 1      | loop until 0
        // 4: LI   R2, 42
        // 5: OUT  R2             | output 42
        // 6: HALT
        $readmemh("programs/countdown.hex", dut.im.memory); 
        #12;
        rst = 1;

        wait (halted);               // run until the CPU says it's done
        repeat (2) @(posedge clk);   // let the last OUT get logged

        $display("Halted at pc = %0d", dut.address);
        $finish;
    end
endmodule

