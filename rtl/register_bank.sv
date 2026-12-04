module register_bank(
    input logic clk,
    input logic rst,
    input logic write_enable,
    input logic [1:0] write_address,
    input logic [7:0] write_data,
    input logic [1:0] read_address_a,
    input logic [1:0] read_address_b,
    output logic [7:0] read_data_a,
    output logic [7:0] read_data_b
);


    logic [3:0] select;
    logic [3:0] register_enable;

    assign register_enable[0] = write_enable & select[0];
    assign register_enable[1] = write_enable & select[1];
    assign register_enable[2] = write_enable & select[2];
    assign register_enable[3] = write_enable & select[3];

    logic [7:0] r0_data;
    logic [7:0] r1_data;
    logic [7:0] r2_data;
    logic [7:0] r3_data;

    register_8bit r0 (
       .clk(clk),
       .rst(rst),
       .enable(register_enable[0]),
       .data_in(write_data),
       .data_out(r0_data)
    );
    register_8bit r1 (
       .clk(clk),
       .rst(rst),
       .enable(register_enable[1]),
       .data_in(write_data),
       .data_out(r1_data)
    );
    register_8bit r2 (
       .clk(clk),
       .rst(rst),
       .enable(register_enable[2]),
       .data_in(write_data),
       .data_out(r2_data)
    );
    register_8bit r3 (
       .clk(clk),
       .rst(rst),
       .enable(register_enable[3]),
       .data_in(write_data),
       .data_out(r3_data)
    );

    register_decoder reg_decoder (
        .address(write_address),
        .select(select)
    );


    always_comb begin
        case (read_address_a)
            2'b00: read_data_a = r0_data;
            2'b01: read_data_a = r1_data;
            2'b10: read_data_a = r2_data;
            2'b11: read_data_a = r3_data;
            default: read_data_a = 8'b0;
        endcase

        case (read_address_b)
            2'b00: read_data_b = r0_data;
            2'b01: read_data_b = r1_data;
            2'b10: read_data_b = r2_data;
            2'b11: read_data_b = r3_data;
            default: read_data_b = 8'b0;
        endcase
    end
endmodule
