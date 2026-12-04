module register_decoder (
    input logic [1:0] address,
    output logic [3:0] select
);

    always_comb begin
        case (address)
            2'b00: select = 4'b0001;
            2'b01: select = 4'b0010;
            2'b10: select = 4'b0100;
            2'b11: select = 4'b1000;
            default: select = 4'b0000;
        endcase
    end

endmodule
