module cpu_datapath (
    input logic clk,
    input logic rst,
    input logic [15:0] instruction,
    input logic [7:0] pc,
    output logic pc_load,
    output logic [7:0] pc_target,
    output logic halt,
    output logic out_valid,
    output logic [7:0] out_data
    );  
    
    // Control Signals
    logic reg_write;
    logic mem_write;
    logic alu_src;
    logic [1:0] branch_type;
    logic jump;
    logic [2:0] alu_control;
    logic [1:0] wb_sel;
    logic [1:0] imm_sel;
    logic rs2_from_rd;
    logic jump_reg;
    logic out_en;
    
    logic branch_taken;

    // Register Bank Signals
    logic [7:0] read_data_a;
    logic [7:0] read_data_b;
    logic [7:0] write_data;

    // ALU Signals
    logic [7:0] alu_operand_b;
    logic [7:0] alu_result;
    logic zero;
    logic lt;

    // Immediate Signals
    logic [7:0] immediate;

    // Memory Signals
    logic [7:0] memory_data;

    // PC Signals
    logic [7:0] pc_plus1;

    // Instruction Decoding Signals
    logic [3:0] opcode;
    logic [2:0] funct;
    logic [1:0] write_address;
    logic [1:0] read_address_a;
    logic [1:0] read_address_b;


    assign opcode = instruction[15:12];
    assign funct = instruction[2:0];
    assign write_address = instruction[11:10];
    assign read_address_a = instruction[9:8];
    assign read_address_b = (rs2_from_rd) ?
                            instruction[11:10] :
                            instruction[7:6];
    always_comb begin
        case (branch_type)
            2'b00: branch_taken = 1'b0;
            2'b01: branch_taken = zero;
            2'b10: branch_taken = ~zero;
            2'b11: branch_taken = lt;
            default: branch_taken = 1'b0;
        endcase
    end
    assign pc_load = jump | branch_taken;
    assign pc_target = jump_reg ? read_data_a : immediate;
    assign pc_plus1 = pc + 8'd1;

    control_unit control_unit (
        .opcode     (opcode),
        .funct      (funct),
        .reg_write  (reg_write),
        .mem_write  (mem_write),
        .alu_src    (alu_src),
        .branch_type(branch_type),
        .jump       (jump),
        .alu_control(alu_control),
        .wb_sel     (wb_sel),
        .imm_sel    (imm_sel),
        .rs2_from_rd(rs2_from_rd),
        .jump_reg   (jump_reg),
        .halt       (halt),
        .out_en     (out_en)
    );
    register_bank reg_bank (
        .clk           (clk),
        .rst           (rst),
        .write_enable  (reg_write),
        .write_address (write_address),
        .write_data    (write_data),
        .read_address_a(read_address_a),
        .read_address_b(read_address_b),
        .read_data_a   (read_data_a),
        .read_data_b   (read_data_b)
    );
    alu_input_mux alu_in_mux (
        .register_data(read_data_b),
        .immediate    (immediate),
        .alu_src      (alu_src),
        .alu_input    (alu_operand_b)
    );
    immediate_generator im_gen (
        .instruction(instruction),
        .imm_sel    (imm_sel),
        .immediate  (immediate)
    );
    alu alu (
        .operand1   (read_data_a),
        .operand2   (alu_operand_b),
        .alu_control(alu_control),
        .result     (alu_result),
        .zero       (zero),
        .lt         (lt)
    );
    writeback_mux wb_mux (
        .alu_result (alu_result),
        .memory_data(memory_data),
        .wb_sel     (wb_sel),
        .immediate  (immediate),
        .pc_plus1   (pc_plus1),
        .writeback  (write_data)
    );
    data_memory data_mem (
        .clk       (clk),
        .mem_write (mem_write),
        .address   (alu_result),
        .write_data(read_data_b),
        .read_data (memory_data)
    );

    always_ff @(posedge clk or negedge rst) begin
        if (!rst) begin
            out_valid <= 1'b0;
            out_data <= 8'd0;
        end else if (out_en) begin
            out_valid <= 1'b1;
            out_data <= read_data_a;
        end else begin
            out_valid <= 1'b0;
        end
    end
endmodule
