module instruction_memory (
    input logic [7:0] address,
    output logic [15:0] instruction
);

    logic [15:0] memory [256];

    initial begin
        int i;
        for (i = 0; i < 256; i += 1) begin
            memory[i] = 16'b0;
        end
    end

    always_comb begin
        instruction = memory[address];
    end

endmodule
