module control_unit(
    input logic [3:0] opcode,
    input logic [2:0] funct,
    output logic reg_write,
    output logic mem_write,
    output logic alu_src,
    output logic [1:0] branch_type,
    output logic jump,
    output logic [2:0] alu_control,
    output logic [1:0] wb_sel,
    output logic [1:0] imm_sel,
    output logic rs2_from_rd,
    output logic jump_reg,
    output logic halt,
    output logic out_en
);

    typedef enum logic [3:0] {
        NOP     = 4'b0000,
        ALU     = 4'b0001,
        LI      = 4'b0010,
        JAL     = 4'b0011,
        JR      = 4'b0100,
        BNE     = 4'b0101,
        LOAD    = 4'b0110,
        STORE   = 4'b0111,
        JMP     = 4'b1000,
        BEQ     = 4'b1001,
        BLT     = 4'b1010,
        SHL     = 4'b1011,
        SHR     = 4'b1100,
        ADDI    = 4'b1101,
        OUT     = 4'b1110,
        HALT    = 4'b1111
    } op_t; 
    op_t op;

    always_comb begin
        op = op_t'(opcode);

        reg_write = 1'b0;
        mem_write = 1'b0;
        alu_src = 1'b0;
        branch_type = 2'b00;
        jump = 1'b0;
        alu_control = 3'b000;
        wb_sel = 2'b00;
        imm_sel = 2'b00;
        rs2_from_rd = 1'b0;
        jump_reg = 1'b0;
        halt = 1'b0;
        out_en = 1'b0;

        case (op)
            NOP: ;
            ALU: begin
                reg_write = 1'b1;
                alu_control = funct;
            end
            LOAD: begin
                reg_write = 1'b1;
                alu_src = 1'b1;
                wb_sel = 2'b01;
                alu_control = 3'b000;
            end
            STORE: begin
                mem_write = 1'b1;
                alu_src = 1'b1;
                alu_control = 3'b000;
                rs2_from_rd = 1'b1;
            end
            JMP: begin
                jump = 1'b1;
                imm_sel = 2'b10;
            end
            BEQ: begin
                branch_type = 2'b01;
                alu_control = 3'b001;
                imm_sel = 2'b10;
                rs2_from_rd = 1'b1;
            end
            SHL: begin
                reg_write = 1'b1;
                alu_control = 3'b110;
                alu_src = 1'b1;
            end
            SHR: begin
                reg_write = 1'b1;
                alu_control = 3'b111;
                alu_src = 1'b1;
            end
            ADDI: begin
                reg_write = 1'b1;
                alu_control = 3'b000;
                alu_src = 1'b1;
                imm_sel = 2'b01;
            end
            LI: begin
                reg_write = 1'b1;
                wb_sel = 2'b10;
                imm_sel = 2'b10;
            end
            JAL: begin
                jump = 1'b1;
                imm_sel = 2'b10;
                reg_write = 1'b1;
                wb_sel = 2'b11;
            end
            JR: begin
                jump = 1;
                jump_reg = 1;
            end
            BNE: begin
                branch_type = 2'b10;
                alu_control = 3'b001;
                imm_sel = 2'b10;
                rs2_from_rd = 1'b1;
            end
            BLT: begin
                branch_type = 2'b11;
                alu_control = 3'b001;
                imm_sel = 2'b10;
                rs2_from_rd = 1'b1;
            end
            OUT: begin
                out_en = 1'b1;
            end
            HALT: begin
                halt =  1'b1;
            end
            default: ;
        endcase
    end
endmodule
