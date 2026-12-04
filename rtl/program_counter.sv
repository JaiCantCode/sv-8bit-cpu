module program_counter (
    input logic clk,
    input logic rst,
    input logic enable,
    input logic load,
    input logic [7:0] pc_in,
    output logic [7:0] pc_out
);

    always_ff @(posedge clk or negedge rst) begin
        if (!rst) begin
            pc_out <= 8'd0;
        end else if (load) begin
            pc_out <= pc_in;
        end else if (enable) begin
            pc_out <= pc_out + 1'b1;
        end
    end
endmodule
