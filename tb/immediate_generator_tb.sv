module immediate_generator_tb;
    logic [15:0] instruction;
    logic [7:0] immediate;

    immediate_generator dut (
        .instruction (instruction),
        .immediate (immediate)
    );

    initial begin
        instruction = 16'h0;

        #1;

        instruction = 16'h1005;
        #1;
        $display("Instruction: %h | Immdiate: %h", instruction, immediate);
        if (immediate == 8'h05) $display("Passed test 1");
        else $error("Failed test 1");

        instruction = 16'h22FF;
        #1;
        $display("Instruction: %h | Immdiate: %h", instruction, immediate);
        if (immediate == 8'h3F) $display("Passed test 2");
        else $error("Failed test 2");

        instruction = 16'hABCD;
        #1;
        $display("Instruction: %h | Immdiate: %h", instruction, immediate);
        if (immediate == 8'h0D) $display("Passed test 3");
        else $error("Failed test 3");

        instruction = 16'h0000;
        #1;
        $display("Instruction: %h | Immdiate: %h", instruction, immediate);
        if (immediate == 8'h00) $display("Passed test 4");
        else $error("Failed test 4");

        instruction = 16'h12A4;
        #1;
        $display("Instruction: %h | Immdiate: %h", instruction, immediate);
        if (immediate == 8'h24) $display("Passed test 5");
        else $error("Failed test 5");

        instruction = 16'h00C5;
        #1;
        $display("Instruction: %h | Immdiate: %h", instruction, immediate);
        if (immediate == 8'h05) $display("Passed test 6");
        else $error("Failed test 6");

        $finish;
    end
endmodule
