module cpu_top_tb;
    logic clk;
    logic rst;

    cpu_top dut (
        .clk(clk),
        .rst(rst)
    );

    always #5 clk = ~clk;
    initial begin
        clk = 0;
        rst = 0;
        #1;

        dut.im.memory[0] = {4'b0110, 2'b10, 2'b00, 2'b00, 6'd10}; // LOAD  R2, [R0+10]
        dut.im.memory[1] = {4'b0110, 2'b11, 2'b00, 2'b00, 6'd11}; // LOAD  R3, [R0+11]
        dut.im.memory[2] = {4'b0001, 2'b01, 2'b10, 2'b11, 6'd0};  // ADD   R1, R2, R3
        dut.im.memory[3] = {4'b0111, 2'b10, 2'b00, 2'b00, 6'd20}; // STORE R2, [R0+20]

        dut.cpu_dp.data_mem.memory[10] = 10;
        dut.cpu_dp.data_mem.memory[11] = 5;

        #12;
        rst = 1;
        
        repeat (5) @(posedge clk); #1;

        $display("R1: %d | R2: %d | R3: %d | data_mem.memory[20]: %d |", 
            dut.cpu_dp.reg_bank.r1_data, 
            dut.cpu_dp.reg_bank.r2_data, 
            dut.cpu_dp.reg_bank.r3_data,
            dut.cpu_dp.data_mem.memory[20]);
        $finish;
    end
endmodule
