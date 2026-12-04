`timescale 1ns/1ps

module instruction_register_tb;

    logic clk;
    logic rst;
    logic enable;
    logic [15:0] instruction_in;
    logic [15:0] instruction_out;

    instruction_register dut (
        .clk(clk),
        .rst(rst),
        .enable(enable),
        .instruction_in(instruction_in),
        .instruction_out(instruction_out)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("instruction_register_tb.vcd");
        $dumpvars(0, instruction_register_tb);

        clk = 1'b0;
        rst = 1'b0;
        enable = 1'b0;
        instruction_in = 16'b0;

        // Test 1: Reset
        #1;
        if (instruction_out == 16'b0) $display("Passed reset test");
        else $error("Failed reset test");

        rst = 1'b1;

        // Test 2: Capture instruction
        instruction_in = 16'h1234;
        enable = 1'b1;
        @(posedge clk);
        #1;

        if (instruction_out == 16'h1234) $display("Passed capture test 1");
        else $error("Failed capture test 1");

        // Test 3: Capture another instruction
        instruction_in = 16'hABCD;
        @(posedge clk);
        #1;

        if (instruction_out == 16'hABCD) $display("Passed capture test 2");
        else $error("Failed capture test 2");

        // Test 4: Hold previous instruction
        enable = 1'b0;
        instruction_in = 16'hFFFF;
        @(posedge clk);
        #1;

        if (instruction_out == 16'hABCD) $display("Passed hold test");
        else $error("Failed hold test");

        // Test 5: Re-enable and capture new instruction
        enable = 1'b1;
        @(posedge clk);
        #1;

        if (instruction_out == 16'hFFFF) $display("Passed re-enable test");
        else $error("Failed re-enable test");

        $finish;
    end

endmodule
