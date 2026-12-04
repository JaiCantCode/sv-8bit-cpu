`timescale 1ns/1ps
module program_counter_tb;
    logic clk;
    logic rst;
    logic enable;
    logic load;
    logic [7:0] pc_in;
    logic [7:0] pc_out;

    program_counter dut (
        .clk(clk),
        .rst(rst),
        .enable(enable),
        .load(load),
        .pc_in(pc_in),
        .pc_out(pc_out)
    );
    
    always #5 clk = ~clk;
    initial begin
        $dumpfile("program_counter_tb.vcd");
        $dumpvars(0, program_counter_tb);

        clk = 1'b0;
        rst = 1'b0;
        enable = 1'b0;
        load = 1'b0;
        pc_in = 8'b0;

        #2;
        if (pc_out == 8'd0) $display("passed reset test");
        else $error("failed reset test");

        rst = 1'b1;
        

        // Test 2: Increment
        enable = 1'b1;
        @(posedge clk);
        #1;

        if (pc_out == 8'd1) $display("passed increment test");
        else $error("failed increment test");

        // Test 3: Hold
        enable = 1'b0;
        @(posedge clk);
        #1;

        if (pc_out == 8'd1) $display("passed hold test");
        else $error("failed hold test");

        // Test 4: Load
        pc_in = 8'd20;
        load = 1'b1;
        @(posedge clk);
        #1;

        if (pc_out == 8'd20) $display("passed load test");
        else $error("failed load test");

        // Test 5: Load priority
        pc_in = 8'd50;
        enable = 1'b1;
        @(posedge clk);
        #1;

        if (pc_out == 8'd50) $display("passed load priority test");
        else $error("failed load priority test");

        // Test 6: Overflow
        load = 1'b1;
        pc_in = 8'd255;
        @(posedge clk);
        #1;

        load = 1'b0;
        @(posedge clk);
        #1;

        if (pc_out == 8'd0) $display("passed overflow test");
        else $error("failed overflow test");

        $finish;
    end
endmodule
