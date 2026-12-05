module control_unit_tb;

    logic [3:0] opcode;
    logic [2:0] funct;
    logic reg_write;
    logic mem_write;
    logic alu_src;
    logic mem_to_reg;
    logic branch;
    logic jump;
    logic [2:0] alu_control;
    logic rs2_from_rd;

    control_unit dut (
        .opcode (opcode),
        .funct (funct),
        .reg_write (reg_write),
        .mem_write (mem_write),
        .alu_src (alu_src),
        .mem_to_reg (mem_to_reg),
        .branch (branch),
        .jump (jump),
        .alu_control (alu_control),
        .rs2_from_rd (rs2_from_rd)
    );

    initial begin
        // NOP
        opcode = 4'b0000;
        #1;
        if (reg_write == 1'b0 && mem_write == 1'b0 &&
            alu_src == 1'b0 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b000 && rs2_from_rd == 1'b0) begin
            $display("Passed NOP test");
        end else $error("Failed NOP test");

        // ALU ADD
        opcode = 4'b0001;
        funct = 3'b000;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b000 && rs2_from_rd == 1'b0) begin
            $display("Passed ADD test");
        end else $error("Failed ADD test");

        // ALU SUB
        opcode = 4'b0001;
        funct = 3'b001;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b001 && rs2_from_rd == 1'b0) begin
            $display("Passed SUB test");
        end else $error("Failed SUB test");

        // ALU AND
        opcode = 4'b0001;
        funct = 3'b010;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b010 && rs2_from_rd == 1'b0) begin
            $display("Passed AND test");
        end else $error("Failed AND test");

        // ALU OR
        opcode = 4'b0001;
        funct = 3'b011;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b011 && rs2_from_rd == 1'b0) begin
            $display("Passed OR test");
        end else $error("Failed OR test");

        // ALU XOR
        opcode = 4'b0001;
        funct = 3'b100;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b100 && rs2_from_rd == 1'b0) begin
            $display("Passed XOR test");
        end else $error("Failed XOR test");

        // LOAD
        opcode = 4'b0110;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b1 && mem_to_reg == 1'b1 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b000 && rs2_from_rd == 1'b0) begin
            $display("Passed LOAD test");
        end else $error("Failed LOAD test");

        // STORE
        opcode = 4'b0111;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b0 && mem_write == 1'b1 &&
            alu_src == 1'b1 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b000 && rs2_from_rd == 1'b1) begin
            $display("Passed STORE test");
        end else $error("Failed STORE test");

        // JMP
        opcode = 4'b1000;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b0 && mem_write == 1'b0 &&
            alu_src == 1'b0 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b1 &&
            alu_control == 3'b000 && rs2_from_rd == 1'b0) begin
            $display("Passed JMP test");
        end else $error("Failed JMP test");

        // BEQ
        opcode = 4'b1001;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b0 && mem_write == 1'b0 &&
            alu_src == 1'b0 && mem_to_reg == 1'b0 &&
            branch == 1'b1 && jump == 1'b0 &&
            alu_control == 3'b001 && rs2_from_rd == 1'b0) begin
            $display("Passed BEQ test");
        end else $error("Failed BEQ test");

        // ALU NOT
        opcode = 4'b0001;
        funct = 3'b101;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b101 && rs2_from_rd == 1'b0) begin
            $display("Passed NOT test");
        end else $error("Failed NOT test");

        // SHL
        opcode = 4'b1011;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b1 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b110 && rs2_from_rd == 1'b0) begin
            $display("Passed SHL test");
        end else $error("Failed SHL test");

        // SHR
        opcode = 4'b1100;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b1 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b111 && rs2_from_rd == 1'b0) begin
            $display("Passed SHR test");
        end else $error("Failed SHR test");

        // ADDI
        opcode = 4'b1101;
        funct = 3'b111;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b1 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b000 && rs2_from_rd == 1'b0) begin
            $display("Passed ADDI test");
        end else $error("Failed ADDI test");

        $finish;
    end
endmodule
