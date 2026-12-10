module cpu_top_tb8;
    logic clk;
    logic rst;

    cpu_top dut (
        .clk(clk),
        .rst(rst)
    );

    always #5 clk  = ~clk;
    initial begin
        clk = 0;
        rst = 0;
        #1;
        // 0: LOAD R2, [R0+11]  | counter = B
        // 1: BEQ R2, R0, 7     | if counter  == 0
        // 2: LOAD R3, [R0+10]  | R3 = A
        // 3: ADD R1, R1, R3    | total += A
        // 4: LOAD R3,  [R0+12] | R3 = 1 (reusing the temp)
        // 5: SUB R2, R2, R3    | counter -= 1
        // 6: JMP 1             | back to the check
        // 7: STORE R1, [R0+20] | save result
        // 8: JMP 8             | halt
        dut.im.memory[0] = {4'b0110, 2'b10, 2'b00, 2'b00, 6'd11};
        dut.im.memory[1] = {4'b1001, 2'b00, 2'b10, 8'd07};
        dut.im.memory[2] = {4'b0110, 2'b11, 2'b00, 2'b00, 6'd10};
        dut.im.memory[3] = {4'b0001, 2'b01, 2'b01, 2'b11, 6'd00};
        dut.im.memory[4] = {4'b0110, 2'b11, 2'b00, 2'b00, 6'd12};
        dut.im.memory[5] = {4'b0001, 2'b10, 2'b10, 2'b11, 3'b000, 3'b001};
        dut.im.memory[6] = {4'b1000, 2'b00, 2'b00, 2'b00, 6'd01};
        dut.im.memory[7] = {4'b0111, 2'b01, 2'b00, 2'b00, 6'd20};
        dut.im.memory[8] = {4'b1000, 2'b00, 2'b00, 2'b00, 6'd8};
        dut.cpu_dp.data_mem.memory[10] = 6;   // A
        dut.cpu_dp.data_mem.memory[11] = 4;   // B
        dut.cpu_dp.data_mem.memory[12] = 1;   // constant 1
        #12;
        rst = 1;

        repeat (32) @(posedge clk); #1;

        $display("R1: %d | R2: %d | R3: %d | data_mem.memory[20]: %d |", 
            dut.cpu_dp.reg_bank.r1_data, 
            dut.cpu_dp.reg_bank.r2_data, 
            dut.cpu_dp.reg_bank.r3_data,
            dut.cpu_dp.data_mem.memory[20]);
        $finish;
    end

    always @(negedge clk) begin
    $display("t=%0t | pc=%d | instr=%h | branch=%b | zero=%b | pc_load=%b | A=%d | B=%d",
        $time, dut.address, dut.instruction,
        dut.cpu_dp.branch_type, dut.cpu_dp.zero, dut.pc_load,
        dut.cpu_dp.read_data_a, dut.cpu_dp.read_data_b);
    end
endmodule


