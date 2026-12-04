module writeback_mux (
    input logic [7:0] alu_result,
    input logic [7:0] memory_data,
    input logic mem_to_reg,
    output logic [7:0] writeback
    );

    always_comb begin
        if (mem_to_reg) writeback = memory_data;
        else writeback = alu_result;
    end
endmodule
