module instruction_register (
    input logic clk,
    input logic rst,
    input logic enable,
    input logic [15:0] instruction_in,
    output logic [15:0] instruction_out
);

always_ff @(posedge clk or negedge rst) begin
    if (!rst) begin
        instruction_out <= 16'b0;
    end else if (enable) begin
        instruction_out <= instruction_in;
    end
end

endmodule
