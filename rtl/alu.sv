module alu (
    input logic [7:0] operand1,
    input logic [7:0] operand2,
    input logic [2:0] alu_control,
    output logic [7:0] result,
    output logic zero,
    output logic lt
);

typedef enum logic [2:0] {
    ADD = 3'b000,
    SUB = 3'b001,
    AND = 3'b010,
    OR = 3'b011,
    XOR = 3'b100,
    NOT = 3'b101,
    SHIFT_L = 3'b110,
    SHIFT_R = 3'b111
} alu_op_t;

alu_op_t op;
assign lt = operand1 < operand2;

always_comb begin
    result = 8'd0;
    zero = 1'b0;
    op = alu_op_t'(alu_control);
    
    case (op)
        ADD: result = operand1 + operand2;
        SUB: result = operand1 - operand2;
        AND: result = operand1 & operand2;
        OR: result = operand1 | operand2;
        XOR: result = operand1 ^ operand2;
        NOT: result = ~operand1;
        SHIFT_L: result = operand1 << operand2[2:0];
        SHIFT_R: result = operand1 >> operand2[2:0];
        default: result = 8'b0;
    endcase
    if (result == 8'd0) zero = 1'b1;
end

endmodule
