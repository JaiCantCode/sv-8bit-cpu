module cpu_top_tb3;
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

        // addr 0: LOAD  R2, [R0+10]  | R2 = 10
        // addr 1: LOAD  R3, [R0+11]  | R3 = 5 (NOT equal to R2)
        // addr 2: BEQ   R2, R3, 4    | not equal, so fall through to address 3
        // addr 3: LOAD  R1, [R0+11]  | runs this time: R1 = 5
        // addr 4: STORE R2, [R0+20]  | memory[20] = 10
        dut.im.memory[0] = {4'b0110, 2'b10, 2'b00, 2'b00, 6'd10};
        dut.im.memory[1] = {4'b0110, 2'b11, 2'b00, 2'b00, 6'd11};
        dut.im.memory[2] = {4'b1001, 2'b11, 2'b10, 8'd04};
        dut.im.memory[3] = {4'b0110, 2'b01, 2'b00, 2'b00, 6'd11};
        dut.im.memory[4] = {4'b0111, 2'b10, 2'b00, 2'b00, 6'd20};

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
always @(negedge clk) begin
    $display("t=%0t | pc=%d | instr=%h | branch=%b | zero=%b | pc_load=%b | A=%d | B=%d",
        $time, dut.address, dut.instruction,
        dut.cpu_dp.branch_type, dut.cpu_dp.zero, dut.pc_load,
        dut.cpu_dp.read_data_a, dut.cpu_dp.read_data_b);
end
endmodule

