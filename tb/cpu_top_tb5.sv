module cpu_top_tb5;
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

        // 0: LOAD R2, [R0+10]  | R2 = 1
        dut.im.memory[0] = {4'b0110, 2'b10, 2'b00, 2'b00, 6'd10};
        // 1: LOAD R3, [R0+11]  | R3 = 3
        dut.im.memory[1] = {4'b0110, 2'b11, 2'b00, 2'b00, 6'd11};
        // 2: BEQ  R1, R3, 5    | if counter == limit, exit
        dut.im.memory[2] = {4'b1001, 2'b00, 2'b01, 2'b11, 6'd05};
        // 3: ADD R1, R1, R2  | counter += 1
        dut.im.memory[3] = {4'b0001, 2'b01, 2'b01, 2'b10, 3'b000, 3'b000};
        // 4: JMP 2  | back to check
        dut.im.memory[4] = {4'b1000, 2'b00, 2'b00, 2'b00, 6'd2};
        // 5: STORE R1, [R0+20] | save result
        dut.im.memory[5] = {4'b0111, 2'b01, 2'b00, 2'b00, 6'd20};
        //dut.im.memory[6] = {4'b1000, 2'b00, 2'b00, 2'b00, 6'd6};
        dut.cpu_dp.data_mem.memory[10] = 1;
        dut.cpu_dp.data_mem.memory[11] = 3;

        #12;
        rst = 1;

        repeat (16) @(posedge clk); #1;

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

