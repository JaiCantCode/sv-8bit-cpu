module cpu_top_tb12;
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

        // 0:   LI    R2, 4            | counter = B
        // 1:   LI    R3, 6            | R3 = A
        // 2:   ADD   R1, R1, R3       | ← loop: total += A
        // 3:   ADDI  R2, R2, -1       |   counter -= 1
        // 4:   BNE   R2, R0, 2        |   loop while counter != 0
        // 5:   STORE R1, [R0+20]      | memory[20] = 24
        // 6:   LI    R2, 200
        // 7:   LI    R3, 10
        // 8:   BLT   R2, R3, 13       | 200 < 10? NO, so fall through
        // 9:   BLT   R3, R2, 11       | 10 < 200? YES, so jump to 11
        // 10:  LI    R1, 99           | trap: only runs if line 9 fails to jump
        // 11:  STORE R1, [R0+21]      | memory[21] = 24 if both BLTs behaved
        // 12:  JMP   12               | halt
        // 13:  LI    R1, 99           | trap: only runs if line 8 wrongly jumps
        // 14:  JMP   11
        dut.im.memory[0] = {4'b0010, 2'b10, 2'b00, 8'd04};
        dut.im.memory[1] = {4'b0010, 2'b11, 2'b00, 8'd06};
        dut.im.memory[2] = {4'b0001, 2'b01, 2'b01, 2'b11, 3'b000, 3'b000};
        dut.im.memory[3] = {4'b1101, 2'b10, 2'b10, 2'b00, 6'b111111};
        dut.im.memory[4] = {4'b0101, 2'b00, 2'b10, 2'b00, 6'd2};
        dut.im.memory[5] = {4'b0111, 2'b01, 2'b00, 2'b00, 6'd20};
        dut.im.memory[6] = {4'b0010, 2'b10, 2'b00, 8'd200};
        dut.im.memory[7] = {4'b0010, 2'b11, 2'b00, 8'd10};
        dut.im.memory[8] = {4'b1010, 2'b11, 2'b10, 8'd13};
        dut.im.memory[9] = {4'b1010, 2'b10, 2'b11, 8'd11};
        dut.im.memory[10] = {4'b0010, 2'b01, 2'b00, 8'd99};
        dut.im.memory[11] = {4'b0111, 2'b01, 2'b00, 2'b00, 6'd21};
        dut.im.memory[12] = {4'b1000, 2'b00, 2'b00, 8'd12};
        dut.im.memory[13] = {4'b0010, 2'b01, 2'b00, 8'd99};
        dut.im.memory[14] = {4'b1000, 2'b00, 2'b00, 8'd11};
        #12;
        rst = 1;

        repeat (32) @(posedge clk); #1;
        $display("R1: %d | memory[20]: %d | memory[21]: %d |",
            dut.cpu_dp.reg_bank.r1_data,
            dut.cpu_dp.data_mem.memory[20],
            dut.cpu_dp.data_mem.memory[21]);


        $finish;
    end

    always @(negedge clk) begin
    $display("t=%0t | pc=%d | instr=%h | branch=%b | zero=%b | pc_load=%b | A=%d | B=%d",
        $time, dut.address, dut.instruction,
        dut.cpu_dp.branch_type, dut.cpu_dp.zero, dut.pc_load,
        dut.cpu_dp.read_data_a, dut.cpu_dp.read_data_b);
    end
endmodule




