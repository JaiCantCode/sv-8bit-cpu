module immediate_generator(
    input logic [15:0] instruction,
    output logic [7:0] immediate
);

    always_comb begin
        immediate = {2'b00, instruction[5:0]};
    end
endmodule
