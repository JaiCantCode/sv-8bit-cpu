module cpu_top_tb10;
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

        // Addr 0:      LI R1, 77        | marker val
        // Addr 1:      JMP 200          | far jump
        // Addr 2:      LI R1, 99        | should be skipped
        // Addr 200:    STORE R1, [R0+20]| proves we land at 200
        // Addr 201:    BEQ R0, R0, 10   | R0 == R0 : so always jumps
        // Addr 202:    LI R1, 99        | should be skipped
        // Addr 10:     STORE R1, [R0+21]| proves we came back
        // Addr 11:     JMP 11           | halt
        dut.im.memory[0] = {4'b0010, 2'b01, 2'b00, 8'd77};
        dut.im.memory[1] = {4'b1000, 2'b00, 2'b00, 8'd200};
        dut.im.memory[2] = {4'b0010, 2'b01, 2'b00, 8'd99};
        dut.im.memory[200] = {4'b0111, 2'b01, 2'b00, 2'b00, 6'd20};
        dut.im.memory[201] = {4'b1001, 2'b00, 2'b00, 8'd10};
        dut.im.memory[202] = {4'b0010, 2'b01, 2'b00, 8'd99};
        dut.im.memory[10] = {4'b0111, 2'b01, 2'b00, 2'b00, 6'd21};
        dut.im.memory[11] = {4'b1000, 2'b00, 2'b00, 2'b00, 6'd11};
        #12;
        rst = 1;

        repeat (10) @(posedge clk); #1;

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




