module alu_tb;

logic [7:0] operand1;
logic [7:0] operand2;
logic [2:0] alu_control;
logic [7:0] result;
logic zero;
logic lt;

alu dut (
    .operand1(operand1),
    .operand2(operand2),
    .alu_control(alu_control),
    .result(result),
    .zero(zero),
    .lt(lt)
);


initial begin
    $dumpfile("alu_tb.vcd");
    $dumpvars(0, alu_tb);
    
    operand1 = 8'd5;
    operand2 = 8'd3;
    alu_control = 3'b000;
    #1;
    if (result == 8'd8) begin
        $display("passed add test");
    end else begin
        $error("failed add test");
    end
    #1;

    operand1 = 8'd9;
    operand2 = 8'd4;
    alu_control = 3'b001;
    #1;
    if (result == 8'd5) begin
        $display("passed sub test");
    end else begin
        $error("failed sub test");
    end
    #1;

    operand1 = 8'hF0;
    operand2 = 8'h0F;
    alu_control = 3'b010;
    #1;
    if (result == 8'h00) begin
        $display("passed and test");
    end else begin
        $error("failed and test");
    end
    #1;

    operand1 = 8'hF0;
    operand2 = 8'h0F;
    alu_control = 3'b011;
    #1;
    if (result == 8'hFF) begin
        $display("passed or test");
    end else begin
        $error("failed or test");
    end
    #1;

    operand1 = 8'hAA;
    operand2 = 8'hFF;
    alu_control = 3'b100;
    #1;
    if (result == 8'h55) begin
        $display("passed xor test");
    end else begin
        $error("failed xor test");
    end
    #1;

    operand1 = 8'hAA;
    operand2 = 00;
    alu_control = 3'b101;
    #1;
    if (result == 8'h55) begin
        $display("passed not test");
    end else begin
        $error("failed not test");
    end
    #1;

    operand1 = 8'd5;
    operand2 = 8'd2;
    alu_control = 3'b110;
    #1;
    if (result == 8'd20) begin
        $display("passed shift left test");
    end else begin
        $error("failed shift left test");
    end
    #1;

    operand1 = 8'd80;
    operand2 = 8'd2;
    alu_control = 3'b111;
    #1;
    if (result == 8'd20) begin
        $display("passed shift right test");
    end else begin
        $error("failed shift right test");
    end
    #1;

    operand1 = 8'hFF;
    operand2 = 8'd1;
    alu_control = 3'b110;
    #1;

    if (result == 8'hFE) begin
        $display("passed shift left overflow test");
    end else begin
        $error("failed shift left overflow test");
    end

    operand1 = 5;
    operand2 = 5;
    alu_control = 3'b001;
    #1;
    $display("| o1: %d | op2: %d | result: %d | zero: %b |",
        operand1,
        operand2,
        result,
        zero
    );
    #1;
    operand1 = 5;
    operand2 = 3;
    alu_control = 3'b001;
    #1;
    $display("| o1: %d | op2: %d | result: %d | zero: %b |",
        operand1,
        operand2,
        result,
        zero
    );

    #1;
    operand1 = 200;
    operand2 = 10;
    alu_control = 3'b001;
    #1;
    $display("| o1: %d | op2: %d | lt: %b |",
        operand1,
        operand2,
        lt
    );
    #1;
    operand1 = 10;
    operand2 = 200;
    alu_control = 3'b001;
    #1;
    $display("| o1: %d | op2: %d | lt: %b |",
        operand1,
        operand2,
        lt
    );
    #1;
    operand1 = 5;
    operand2 = 5;
    alu_control = 3'b001;
    #1;
    $display("| o1: %d | op2: %d | lt: %b |",
        operand1,
        operand2,
        lt
    );

    $finish;
end

endmodule
