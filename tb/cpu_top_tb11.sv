module cpu_top_tb11;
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

        // 0:  LI    R1, 5          | first argument
        // 1:  JAL   R3, 20         | call double, R3 = 2
        // 2:  STORE R1, [R0+30]    | memory[30] = 10
        // 3:  LI    R1, 7          | second argument
        // 4:  JAL   R3, 20         | call double again, R3 = 5
        // 5:  STORE R1, [R0+31]    | memory[31] = 14
        // 6:  JMP   6              | halt
        // 20: ADD   R1, R1, R1     | double: R1 = R1 + R1
        // 21: JR    R3             | return to caller
        dut.im.memory[0] = {4'b0010, 2'b01, 2'b00, 8'd05};
        dut.im.memory[1] = {4'b0011, 2'b11, 2'b00, 8'd20};
        dut.im.memory[2] = {4'b0111, 2'b01, 2'b00, 2'b00, 6'd30};
        dut.im.memory[3] = {4'b0010, 2'b01, 2'b00, 8'd07};
        dut.im.memory[4] = {4'b0011, 2'b11, 2'b00, 8'd20};
        dut.im.memory[5] = {4'b0111, 2'b01, 2'b00, 2'b00, 6'd31};
        dut.im.memory[6] = {4'b1000, 2'b0, 2'b00, 8'd06};
        dut.im.memory[20] = {4'b0001, 2'b01, 2'b01, 2'b01, 6'd00};
        dut.im.memory[21] = {4'b0100, 2'b00, 2'b11, 8'd00};
        #12;
        rst = 1;

        repeat (13) @(posedge clk); #1;

        $display("R1: %d | R3: %d | memory[30]: %d | memory[31]: %d |",
            dut.cpu_dp.reg_bank.r1_data,
            dut.cpu_dp.reg_bank.r3_data,
            dut.cpu_dp.data_mem.memory[30],
            dut.cpu_dp.data_mem.memory[31]);
        $finish;
    end

    always @(negedge clk) begin
    $display("t=%0t | pc=%d | instr=%h | branch=%b | zero=%b | pc_load=%b | A=%d | B=%d",
        $time, dut.address, dut.instruction,
        dut.cpu_dp.branch_type, dut.cpu_dp.zero, dut.pc_load,
        dut.cpu_dp.read_data_a, dut.cpu_dp.read_data_b);
    end
endmodule





