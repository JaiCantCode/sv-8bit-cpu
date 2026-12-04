module cpu_top_tb6;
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

        dut.im.memory[0] = {4'b0110, 2'b10, 2'b00, 2'b00, 6'd10};   // LOAD  R2, [R0+10]
        dut.im.memory[1] = {4'b1011, 2'b01, 2'b10, 2'b00, 6'd2};    // SHL R1, R2, 2
        dut.im.memory[2] = {4'b0111, 2'b01, 2'b00, 2'b00, 6'd20};   // STORE R1, [R0+20]
        dut.im.memory[3] = {4'b1100, 2'b01, 2'b10, 2'b00, 6'd1};    // SHR R1, R2, 1
        dut.im.memory[4] = {4'b0111, 2'b01, 2'b00, 2'b00, 6'd21};   // STORE R1, [R0+21]
        dut.im.memory[5] = {4'b0110, 2'b10, 2'b00, 2'b00, 6'd11};   // LOAD  R2, [R0+11]
        dut.im.memory[6] = {4'b1011, 2'b01, 2'b10, 2'b00, 6'd2};    // SHL R1, R2, 2
        dut.im.memory[7] = {4'b0111, 2'b01, 2'b00, 2'b00, 6'd22};   // STORE R1, [R0+22]

        dut.cpu_dp.data_mem.memory[10] = 10;
        dut.cpu_dp.data_mem.memory[11] = 200;

        #12;
        rst = 1;

        repeat (8) @(posedge clk); #1;

        $display("mem[20]: %d | mem[21]: %d | mem[22]: %d",
            dut.cpu_dp.data_mem.memory[20],
            dut.cpu_dp.data_mem.memory[21],
            dut.cpu_dp.data_mem.memory[22]);
        $finish;
    end

endmodule


