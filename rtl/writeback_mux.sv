module writeback_mux (
    input logic [7:0] alu_result,
    input logic [7:0] memory_data,
    input logic [1:0] wb_sel,
    input logic [7:0] immediate,
    input logic [7:0] pc_plus1,
    output logic [7:0] writeback
    );

    always_comb begin

        case (wb_sel)
            2'b00: writeback = alu_result;
            2'b01: writeback = memory_data;
            2'b10: writeback = immediate;
            2'b11: writeback = pc_plus1;
            default: writeback = alu_result;
        endcase
    end
endmodule
