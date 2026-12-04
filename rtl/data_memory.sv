module data_memory(
    input logic clk,
    input logic mem_write,
    input logic [7:0] address,
    input logic [7:0] write_data,
    output logic [7:0] read_data
    );

    logic [7:0] memory[256];

    always_comb begin
        read_data = memory[address];
    end

    always_ff @(posedge clk) begin
        if (mem_write) begin
            memory[address] <= write_data;
        end
    end
endmodule
