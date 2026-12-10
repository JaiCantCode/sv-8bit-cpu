module control_unit_tb;

    logic [3:0] opcode;
    logic [2:0] funct;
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
    logic halt;
    logic out_en;

    control_unit dut (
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

    initial begin
        // NOP
        opcode = 4'b0000;
        #1;
        if (reg_write == 1'b0 && mem_write == 1'b0 &&
            alu_src == 1'b0 && wb_sel == 2'b00 && imm_sel == 2'b00 &&
            branch_type == 2'b00 && jump == 1'b0 && jump_reg == 1'b0 &&
            alu_control == 3'b000 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b0) begin
            $display("Passed NOP test");
        end else $error("Failed NOP test");

        // ALU ADD
        opcode = 4'b0001;
        funct = 3'b000;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && wb_sel == 2'b00 && imm_sel == 2'b00 &&
            branch_type == 2'b00 && jump == 1'b0 && jump_reg == 1'b0 &&
            alu_control == 3'b000 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b0) begin
            $display("Passed ADD test");
        end else $error("Failed ADD test");

        // ALU SUB
        opcode = 4'b0001;
        funct = 3'b001;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && wb_sel == 2'b00 && imm_sel == 2'b00 &&
            branch_type == 2'b00 && jump == 1'b0 && jump_reg == 1'b0 &&
            alu_control == 3'b001 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b0) begin
            $display("Passed SUB test");
        end else $error("Failed SUB test");

        // ALU AND
        opcode = 4'b0001;
        funct = 3'b010;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && wb_sel == 2'b00 && imm_sel == 2'b00 &&
            branch_type == 2'b00 && jump == 1'b0 && jump_reg == 1'b0 &&
            alu_control == 3'b010 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b0) begin
            $display("Passed AND test");
        end else $error("Failed AND test");

        // ALU OR
        opcode = 4'b0001;
        funct = 3'b011;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && wb_sel == 2'b00 && imm_sel == 2'b00 &&
            branch_type == 2'b00 && jump == 1'b0 && jump_reg == 1'b0 &&
            alu_control == 3'b011 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b0) begin
            $display("Passed OR test");
        end else $error("Failed OR test");

        // ALU XOR
        opcode = 4'b0001;
        funct = 3'b100;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && wb_sel == 2'b00 && imm_sel == 2'b00 &&
            branch_type == 2'b00 && jump == 1'b0 && jump_reg == 1'b0 &&
            alu_control == 3'b100 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b0) begin
            $display("Passed XOR test");
        end else $error("Failed XOR test");

        // LOAD
        opcode = 4'b0110;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b1 && wb_sel == 2'b01 && imm_sel == 2'b00 &&
            branch_type == 2'b00 && jump == 1'b0 && jump_reg == 1'b0 &&
            alu_control == 3'b000 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b0) begin
            $display("Passed LOAD test");
        end else $error("Failed LOAD test");

        // STORE
        opcode = 4'b0111;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b0 && mem_write == 1'b1 &&
            alu_src == 1'b1 && wb_sel == 2'b00 && imm_sel == 2'b00 &&
            branch_type == 2'b00 && jump == 1'b0 && jump_reg == 1'b0 &&
            alu_control == 3'b000 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b1) begin
            $display("Passed STORE test");
        end else $error("Failed STORE test");

        // JMP
        opcode = 4'b1000;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b0 && mem_write == 1'b0 &&
            alu_src == 1'b0 && wb_sel == 2'b00 && imm_sel == 2'b10 &&
            branch_type == 2'b00 && jump == 1'b1 && jump_reg == 1'b0 &&
            alu_control == 3'b000 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b0) begin
            $display("Passed JMP test");
        end else $error("Failed JMP test");

        // BEQ
        opcode = 4'b1001;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b0 && mem_write == 1'b0 &&
            alu_src == 1'b0 && wb_sel == 2'b00 && imm_sel == 2'b10 &&
            branch_type == 2'b01 && jump == 1'b0 && jump_reg == 1'b0 &&
            alu_control == 3'b001 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b1) begin
            $display("Passed BEQ test");
        end else $error("Failed BEQ test");

        // ALU NOT
        opcode = 4'b0001;
        funct = 3'b101;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && wb_sel == 2'b00 && imm_sel == 2'b00 &&
            branch_type == 2'b00 && jump == 1'b0 && jump_reg == 1'b0 &&
            alu_control == 3'b101 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b0) begin
            $display("Passed NOT test");
        end else $error("Failed NOT test");

        // SHL
        opcode = 4'b1011;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b1 && wb_sel == 2'b00 && imm_sel == 2'b00 &&
            branch_type == 2'b00 && jump == 1'b0 && jump_reg == 1'b0 &&
            alu_control == 3'b110 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b0) begin
            $display("Passed SHL test");
        end else $error("Failed SHL test");

        // SHR
        opcode = 4'b1100;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b1 && wb_sel == 2'b00 && imm_sel == 2'b00 &&
            branch_type == 2'b00 && jump == 1'b0 && jump_reg == 1'b0 &&
            alu_control == 3'b111 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b0) begin
            $display("Passed SHR test");
        end else $error("Failed SHR test");

        // ADDI
        opcode = 4'b1101;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b1 && wb_sel == 2'b00 && imm_sel == 2'b01 &&
            branch_type == 2'b00 && jump == 1'b0 && jump_reg == 1'b0 &&
            alu_control == 3'b000 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b0) begin
            $display("Passed ADDI test");
        end else $error("Failed ADDI test");

        // LI
        opcode = 4'b0010;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && wb_sel == 2'b10 && imm_sel == 2'b10 &&
            branch_type == 2'b00 && jump == 1'b0 && jump_reg == 1'b0 &&
            alu_control == 3'b000 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b0) begin
            $display("Passed LI test");
        end else $error("Failed LI test");

        // JAL
        opcode = 4'b0011;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && wb_sel == 2'b11 && imm_sel == 2'b10 &&
            branch_type == 2'b00 && jump == 1'b1 && jump_reg == 1'b0 &&
            alu_control == 3'b000 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b0) begin
            $display("Passed JAL test");
        end else $error("Failed JAL test");
        
        // JR
        opcode = 4'b0100;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b0 && mem_write == 1'b0 &&
            alu_src == 1'b0 && wb_sel == 2'b00 && imm_sel == 2'b00 &&
            branch_type == 2'b00 && jump == 1'b1 && jump_reg == 1'b1 &&
            alu_control == 3'b000 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b0) begin
            $display("Passed JR test");
        end else $error("Failed JR test");

        // BNE
        opcode = 4'b0101;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b0 && mem_write == 1'b0 &&
            alu_src == 1'b0 && wb_sel == 2'b00 && imm_sel == 2'b10 &&
            branch_type == 2'b10 && jump == 1'b0 && jump_reg == 1'b0 &&
            alu_control == 3'b001 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b1) begin
            $display("Passed BNE test");
        end else $error("Failed BNE test");
        
        // BLT
        opcode = 4'b1010;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b0 && mem_write == 1'b0 &&
            alu_src == 1'b0 && wb_sel == 2'b00 && imm_sel == 2'b10 &&
            branch_type == 2'b11 && jump == 1'b0 && jump_reg == 1'b0 &&
            alu_control == 3'b001 && halt == 1'b0 && out_en == 1'b0 && rs2_from_rd == 1'b1) begin
            $display("Passed BLT test");
        end else $error("Failed BLT test");
        
        // OUT
        opcode = 4'b1110;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b0 && mem_write == 1'b0 &&
            alu_src == 1'b0 && wb_sel == 2'b00 && imm_sel == 2'b00 &&
            branch_type == 2'b00 && jump == 1'b0 && jump_reg == 1'b0 &&
            alu_control == 3'b000 && halt == 1'b0 && out_en == 1'b1 && rs2_from_rd == 1'b0) begin
            $display("Passed OUT test");
        end else $error("Failed OUT test");
        
        // HALT
        opcode = 4'b1111;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b0 && mem_write == 1'b0 &&
            alu_src == 1'b0 && wb_sel == 2'b00 && imm_sel == 2'b00 &&
            branch_type == 2'b00 && jump == 1'b0 && jump_reg == 1'b0 &&
            alu_control == 3'b000 && halt == 1'b1 && out_en == 1'b0 && rs2_from_rd == 1'b0) begin
            $display("Passed HALT test");
        end else $error("Failed HALT test");

        $finish;
    end
endmodule
