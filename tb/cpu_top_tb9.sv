module cpu_top_tb9;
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

        // 0: LI R2, 4          | counter = B
        // 1: LI R3, 6          | R3 = A
        // 2: BEQ R2, R0, 6     | if counter  == 0
        // 3: ADD R1, R1, R3    | total += A
        // 4: ADDI R2, R2, -1   | counter -= 1
        // 5: JMP 2             | back to the check
        // 6: STORE R1, [R0+20] | save result
        // 7: JMP 7             | halt
        dut.im.memory[0] = {4'b0010, 2'b10, 2'b00, 8'd04};
        dut.im.memory[1] = {4'b0010, 2'b11, 2'b00, 8'd06};
        dut.im.memory[2] = {4'b1001, 2'b00, 2'b10, 2'b00, 6'd06};
        dut.im.memory[3] = {4'b0001, 2'b01, 2'b01, 2'b11, 6'd00};
        dut.im.memory[4] = {4'b1101, 2'b10, 2'b10, 2'b00, 6'b111111};
        dut.im.memory[5] = {4'b1000, 2'b00, 2'b00, 2'b00, 6'd02};
        dut.im.memory[6] = {4'b0111, 2'b01, 2'b00, 2'b00, 6'd20};
        dut.im.memory[7] = {4'b1000, 2'b00, 2'b00, 2'b00, 6'd7};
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
        dut.cpu_dp.branch, dut.cpu_dp.zero, dut.pc_load,
        dut.cpu_dp.read_data_a, dut.cpu_dp.read_data_b);
    end
endmodule



