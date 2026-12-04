module register_bank_tb;

    logic clk;
    logic rst;
    logic write_enable;
    logic [1:0] write_address;
    logic [7:0] write_data;

    logic [1:0] read_address_a;
    logic [1:0] read_address_b;

    logic [7:0] read_data_a;
    logic [7:0] read_data_b;

    register_bank dut (
        .clk(clk),
        .rst(rst),
        .write_enable(write_enable),
        .write_address(write_address),
        .write_data(write_data),
        .read_address_a(read_address_a),
        .read_address_b(read_address_b),
        .read_data_a(read_data_a),
        .read_data_b(read_data_b)
    );

    always #5 clk = ~clk;
    initial begin
        $dumpfile("register_test.vcd");
        $dumpvars(0, register_bank_tb);

        clk = 0;
        rst = 0;
        write_enable = 0;
        write_address = 0;
        write_data = 0;
        read_address_a = 0;
        read_address_b = 0;

        #2;
        rst = 1;
        @(posedge clk);

        write_address = 2'b00;
        write_data = 8'hAA;
        write_enable = 1'b1;
        @(posedge clk); #1;

        write_address = 2'b01;
        write_data = 8'hBB;
        write_enable = 1'b1;
        @(posedge clk); #1;

        write_address = 2'b10;
        write_data = 8'hCC;
        write_enable = 1'b1;
        @(posedge clk); #1;

        write_address = 2'b11;
        write_data = 8'hDD;
        write_enable = 1'b1;
        @(posedge clk); #1;

        write_enable = 0;
        #1;
        write_address = 2'b00;
        write_data = 8'hFF;
        @(posedge clk); #1;



        read_address_a = 2'b00;
        read_address_b = 2'b01;
        #1;
        $display("Read A: %h | Read B: %h", read_data_a, read_data_b);
        #1;
        read_address_a = 2'b10;
        read_address_b = 2'b11;
        #1;
        $display("Read A: %h | Read B: %h", read_data_a, read_data_b);


        rst = 0;
        #1;

        read_address_a = 2'b00;
        read_address_b = 2'b11;
        #1;

        if (read_data_a !== 8'h00 || read_data_b !== 8'h00)
            $error("Reset test failed!");
        else
            $display("Reset test passed!");

        $finish;
    end

endmodule
