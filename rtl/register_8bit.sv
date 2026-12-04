module register_8bit (
    input logic clk,
    input logic rst,
    input logic enable,
    input logic [7:0] data_in,
    output logic [7:0] data_out
);
    always_ff @(posedge clk or negedge rst) begin
        if (!rst) begin
            data_out <= 8'b0;
        end else if (enable) begin
            data_out <= data_in;
        end
    end
endmodule
