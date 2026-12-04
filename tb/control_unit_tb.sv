module control_unit_tb;

    logic [3:0] opcode;

    logic reg_write;
    logic mem_write;
    logic alu_src;
    logic mem_to_reg;
    logic branch;
    logic jump;
    logic [2:0] alu_control;

    control_unit dut (
        .opcode (opcode),
        .reg_write (reg_write),
        .mem_write (mem_write),
        .alu_src (alu_src),
        .mem_to_reg (mem_to_reg),
        .branch (branch),
        .jump (jump),
        .alu_control (alu_control)
    );

    initial begin
        // NOP
        opcode = 4'b0000;
        #1;
        if (reg_write == 1'b0 && mem_write == 1'b0 &&
            alu_src == 1'b0 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b000) begin
            $display("Passed NOP test");
        end else $error("Failed NOP test");

        // ADD
        opcode = 4'b0001;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b000) begin
            $display("Passed ADD test");
        end else $error("Failed ADD test");

        // SUB
        opcode = 4'b0010;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b001) begin
            $display("Passed SUB test");
        end else $error("Failed SUB test");

        // AND
        opcode = 4'b0011;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b010) begin
            $display("Passed AND test");
        end else $error("Failed AND test");

        // OR
        opcode = 4'b0100;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b011) begin
            $display("Passed OR test");
        end else $error("Failed OR test");

        // XOR
        opcode = 4'b0101;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b100) begin
            $display("Passed XOR test");
        end else $error("Failed XOR test");

        // LOAD
        opcode = 4'b0110;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b1 && mem_to_reg == 1'b1 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b000) begin
            $display("Passed LOAD test");
        end else $error("Failed LOAD test");

        // STORE
        opcode = 4'b0111;
        #1;
        if (reg_write == 1'b0 && mem_write == 1'b1 &&
            alu_src == 1'b1 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b000) begin
            $display("Passed STORE test");
        end else $error("Failed STORE test");

        // JMP
        opcode = 4'b1000;
        #1;
        if (reg_write == 1'b0 && mem_write == 1'b0 &&
            alu_src == 1'b0 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b1 &&
            alu_control == 3'b000) begin
            $display("Passed JMP test");
        end else $error("Failed JMP test");

        // BEQ
        opcode = 4'b1001;
        #1;
        if (reg_write == 1'b0 && mem_write == 1'b0 &&
            alu_src == 1'b0 && mem_to_reg == 1'b0 &&
            branch == 1'b1 && jump == 1'b0 &&
            alu_control == 3'b001) begin
            $display("Passed BEQ test");
        end else $error("Failed BEQ test");

        // NOT
        opcode = 4'b1010;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b0 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b101) begin
            $display("Passed NOT test");
        end else $error("Failed NOT test");

        // SHL
        opcode = 4'b1011;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b1 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b110) begin
            $display("Passed SHL test");
        end else $error("Failed SHL test");

        // SHR
        opcode = 4'b1100;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b1 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b111) begin
            $display("Passed SHR test");
        end else $error("Failed SHR test");

        // ADDI
        opcode = 4'b1101;
        #1;
        if (reg_write == 1'b1 && mem_write == 1'b0 &&
            alu_src == 1'b1 && mem_to_reg == 1'b0 &&
            branch == 1'b0 && jump == 1'b0 &&
            alu_control == 3'b000) begin
            $display("Passed ADDI test");
        end else $error("Failed ADDI test");

        $finish;
    end
endmodule
