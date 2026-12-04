module instruction_memory_tb;

    logic [7:0] address;
    logic [15:0] instruction;

    instruction_memory dut (
        .address    (address),
        .instruction(instruction)
    );

    initial begin
        $dumpfile("instruction_memory_tb.vcd");
        $dumpvars(0, instruction_memory_tb);

        dut.memory[0] = 16'h1234;
        dut.memory[1] = 16'h1111;
        dut.memory[2] = 16'hFFFF;
        dut.memory[3] = 16'hAAAA;
        dut.memory[55] = 16'hBBBB;
        #1;

        address = 8'd0;
        #1;
        if (instruction == 16'h1234) $display("Passed memory 1 test");
        else $error("Failed memory 1 test");
        #1;

        address = 8'd1;
        #1;
        if (instruction == 16'h1111) $display("Passed memory 2 test");
        else $error("Failed memory 2 test");
        #1;

        address = 8'd2;
        #1;
        if (instruction == 16'hFFFF) $display("Passed memory 3 test");
        else $error("Failed memory 3 test");
        #1;

        address = 8'd3;
        #1;
        if (instruction == 16'hAAAA) $display("Passed memory 4 test");
        else $error("Failed memory 4 test");
        #1;

        address = 8'd55;
        #1;
        if (instruction == 16'hBBBB) $display("Passed memory 5 test");
        else $error("Failed memory 5 test");
        #1;

        address = 8'd100;
        #1;
        if (instruction == 16'b0) $display("Passed memory 6 test");
        else $error("Failed memory 6 test");
        #1;

        $finish;
    end
endmodule
