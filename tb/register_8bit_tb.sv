`timescale 1ns/1ps
module register_8bit_tb;

logic clk;
logic rst;
logic enable;
logic [7:0] data_in;
logic [7:0] data_out;

register_8bit dut (
    .clk(clk),
    .rst(rst),
    .enable(enable),
    .data_in(data_in),
    .data_out(data_out)
);

always #5 clk = ~clk;
initial begin
    $dumpfile("register.vcd");
    $dumpvars(0, register_8bit_tb);
    clk = 1'b0;
    rst = 1'b0;
    enable = 1'b0;
    #1;
    rst = 1'b1;

    enable = 1'b1;
    data_in = 8'd15;
    @(posedge clk); #1;
    if (data_out !== 8'd15)
        $error("Reg Test 1 Failed");
    else
        $display("Reg Test 1 Passed");
    rst = 1'b0;
    #1;
    if (data_out !== 8'd0)
        $error("Reset test 1 failed!");
    rst = 1'b1;
    #1;

    enable = 1'b1;
    data_in = 8'd25;
    @(posedge clk); #1;
    if (data_out !== 8'd25)
        $error("Reg Test 2 Failed");
    else
        $display("Reg Test 2 Passed");
    rst = 0;
    #1;
    if (data_out !== 8'd0)
        $error("Reset test 2 failed!");
    rst = 1;
    #1;

    enable = 1'b1;
    data_in = 8'd32;
    @(posedge clk); #1;
    if (data_out !== 8'd32)
        $error("Reg Test 3 Failed");
    else
        $display("Reg Test 3 Passed");

    rst = 0;
    #1;
    if (data_out !== 8'd0)
        $error("Reset test 3 failed!");
    rst = 1;
    #1;

    enable = 1'b1;
    data_in = 8'd10;
    @(posedge clk); #1;
    if (data_out !== 8'd10)
        $error("Reg Test 4 Failed");
    else
        $display("Reg Test 4 Passed");

    rst = 0;
    #1;
    if (data_out !== 8'd0)
        $error("Reset test 4 failed!");

    enable = 1'b0;
    data_in = 8'd99;
    @(posedge clk); #1;
    if (data_out !== 8'd10)
        $error("Hold test failed");
    else
        $display("Hold test passed");
    $finish;
end

endmodule
