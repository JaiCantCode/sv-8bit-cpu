module cpu_top(
    input logic clk,
    input logic rst
);

logic [7:0] address;
logic [15:0] instruction;
logic pc_load;
logic [7:0] pc_target;


program_counter pc (
    .clk   (clk),
    .rst   (rst),
    .enable(1'b1),
    .load  (pc_load),
    .pc_in (pc_target),
    .pc_out(address)
);
instruction_memory im (
    .address    (address),
    .instruction(instruction)
);
cpu_datapath cpu_dp (
    .clk        (clk),
    .rst        (rst),
    .instruction(instruction),
    .pc_load    (pc_load),
    .pc_target  (pc_target),
    .pc         (address)
);

endmodule
