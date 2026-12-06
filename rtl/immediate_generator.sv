module immediate_generator(
    input logic [15:0] instruction,
    input logic [1:0] imm_sel,
    output logic [7:0] immediate
);

    always_comb begin
        immediate = {2'b00, instruction[5:0]};
        case (imm_sel)
            2'b00: immediate = {2'b00, instruction[5:0]};
            2'b01: immediate = {{2{instruction[5]}}, instruction[5:0]};
            2'b10: immediate = instruction[7:0];
            2'b11: ;
            default: immediate = {2'b00, instruction[5:0]};
        endcase
    end
endmodule
