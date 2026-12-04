module control_unit(
    input logic [3:0] opcode,
    output logic reg_write,
    output logic mem_write,
    output logic alu_src,
    output logic mem_to_reg,
    output logic branch,
    output logic jump,
    output logic [2:0] alu_control
);

    typedef enum logic [3:0] {
        NOP = 4'b0000,
        ADD = 4'b0001,
        SUB = 4'b0010,
        AND = 4'b0011,
        OR = 4'b0100,
        XOR = 4'b0101,
        LOAD = 4'b0110,
        STORE = 4'b0111,
        JMP = 4'b1000,
        BEQ = 4'b1001,
        NOT = 4'b1010,
        SHL = 4'b1011,
        SHR = 4'b1100,
        ADDI = 4'b1101
    } op_t;

    always_comb begin
        reg_write = 1'b0;
        mem_write = 1'b0;
        alu_src = 1'b0;
        mem_to_reg = 1'b0;
        branch = 1'b0;
        jump = 1'b0;
        alu_control = 3'b000;

        case (opcode)
            NOP: ;
            ADD: begin
                reg_write = 1'b1;
                alu_control = 3'b000;
            end
            SUB: begin
                reg_write = 1'b1;
                alu_control = 3'b001;
            end
            AND: begin
                reg_write = 1'b1;
                alu_control = 3'b010;
            end
            OR: begin
                reg_write = 1'b1;
                alu_control = 3'b011;
            end
            XOR: begin
                reg_write = 1'b1;
                alu_control = 3'b100;
            end
            LOAD: begin
                reg_write = 1'b1;
                alu_src = 1'b1;
                mem_to_reg = 1'b1;
                alu_control = 3'b000;
            end
            STORE: begin
                mem_write = 1'b1;
                alu_src = 1'b1;
                alu_control = 3'b000;
            end
            JMP: begin
                jump = 1'b1;
            end
            BEQ: begin
                branch = 1'b1;
                alu_control = 3'b001;
            end
            NOT: begin
                reg_write = 1'b1;
                alu_control = 3'b101;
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
            end
            default: ;
        endcase
    end
endmodule
