module data_memory_tb;
    logic clk;
    logic mem_write;
    logic [7:0] address;
    logic [7:0] write_data;
    logic [7:0] read_data;

    data_memory dut (
        .clk       (clk),
        .mem_write (mem_write),
        .address   (address),
        .write_data(write_data),
        .read_data (read_data)
    );
    always #5 clk = ~clk;
    initial begin
        int i;
        for (i = 0; i < 256; i += 1) begin
            dut.memory[i] = 8'b0; 
        end

        clk = 0;
        mem_write = 0;
        address = 0;
        write_data = 0;

        @(posedge clk); #1;
        address = 8'h10;
        write_data = 8'h2A;
        mem_write = 1'b1;
        @(posedge clk); #1;
        mem_write = 1'b0;
        @(posedge clk); #1;
        if (read_data == 8'h2A) $display("Passed test 1");
        else $error("Failed test 1");

        @(posedge clk); #1;
        address = 8'h20;
        write_data = 8'h55;
        mem_write = 1'b1;
        @(posedge clk); #1;
        mem_write = 1'b0;
        @(posedge clk); #1;
        address = 8'h10;
        @(posedge clk); #1;
        if (read_data == 8'h2A) $display("Passed test 2");
        else $error("Failed test 2");

        $finish;
    end
endmodule
