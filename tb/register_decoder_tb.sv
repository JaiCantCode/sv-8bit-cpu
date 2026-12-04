module register_decoder_tb;
    logic [1:0] address;
    logic [3:0] select;

    register_decoder dut (
       .address(address),
       .select(select)
    );

    always begin
        $dumpfile("register.vcd");
        $dumpvars(0, register_decoder_tb);
        address = 2'b00;
        #1;
        $display("%b", select);
        #1;
        address = 2'b01;
        #1;
        $display("%b", select);
        #1;
        address = 2'b10;
        #1;
        $display("%b", select);
        #1;
        address = 2'b11;
        #1;
        $display("%b", select);
        #1;
        $finish;
    end
endmodule
