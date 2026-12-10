module cpu_top_tb13;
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

    // Log every value the CPU outputs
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
        dut.im.memory[0] = {4'b0010, 2'b01, 2'b00, 8'd3};
        dut.im.memory[1] = {4'b1110, 2'b00, 2'b01, 8'd0};
        dut.im.memory[2] = {4'b1101, 2'b01, 2'b01, 2'b00, 6'b111111};
        dut.im.memory[3] = {4'b0101, 2'b00, 2'b01, 8'd1};
        dut.im.memory[4] = {4'b0010, 2'b10, 2'b00, 8'd42};
        dut.im.memory[5] = {4'b1110, 2'b00, 2'b10, 8'd0};
        dut.im.memory[6] = {4'b1111, 12'd0};

        #12;
        rst = 1;

        wait (halted);               // run until the CPU says it's done
        repeat (2) @(posedge clk);   // let the last OUT get logged

        $display("Halted at pc = %0d", dut.address);
        $finish;
    end
endmodule
