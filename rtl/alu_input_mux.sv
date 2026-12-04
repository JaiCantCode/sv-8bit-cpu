module alu_input_mux(
    input logic [7:0] register_data,
    input logic [7:0] immediate,
    input logic alu_src,
    output logic [7:0] alu_input
    );

    always_comb begin
        if (alu_src) alu_input = immediate;
        else alu_input = register_data;
    end

endmodule
