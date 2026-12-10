module cpu_datapath_tb;
    logic clk;
    logic rst;
    logic [15:0] instruction;
    logic [7:0] pc;
    logic pc_load;
    logic [7:0] pc_target;

    cpu_datapath dut (
        .clk        (clk),
        .rst        (rst),
        .instruction(instruction),
        .pc         (pc),
        .pc_load    (pc_load),
        .pc_target  (pc_target)
    );

    always #5 clk = ~clk;

    int failures = 0;

    // Compare a value against what we expect and report pass/fail
    task automatic check(input string name, input logic [7:0] got, input logic [7:0] expected);
        if (got === expected) $display("Passed %s (%0d)", name, got);
        else begin
            $error("Failed %s: got %0d, expected %0d", name, got, expected);
            failures++;
        end
    endtask

    initial begin
        clk = 1'b0;
        rst = 1'b0;
        pc = 8'd0;
        instruction = 16'b0;
        @(posedge clk); #1;

        // Initialize data memory
        dut.data_mem.memory[10] = 8'd10;
        dut.data_mem.memory[11] = 8'd5;

        @(posedge clk); #1;
        rst = 1'b1;
        @(posedge clk); #1;

        // ---------------- Memory and ALU ----------------

        // LOAD R2, [R0 + 10]  | R2 = 10
        instruction = {4'b0110, 2'b10, 2'b00, 2'b00, 6'd10};
        @(posedge clk); #1;
        check("LOAD R2", dut.reg_bank.r2_data, 8'd10);

        // LOAD R3, [R0 + 11]  | R3 = 5
        instruction = {4'b0110, 2'b11, 2'b00, 2'b00, 6'd11};
        @(posedge clk); #1;
        check("LOAD R3", dut.reg_bank.r3_data, 8'd5);

        // ADD R1, R2, R3      | 10 + 5 = 15
        instruction = {4'b0001, 2'b01, 2'b10, 2'b11, 3'b000, 3'b000};
        @(posedge clk); #1;
        check("ADD", dut.reg_bank.r1_data, 8'd15);

        // STORE R2, [R0 + 20] | memory[20] = 10
        instruction = {4'b0111, 2'b10, 2'b00, 2'b00, 6'd20};
        @(posedge clk); #1;
        check("STORE", dut.data_mem.memory[20], 8'd10);

        // LOAD R3, [R0 + 20]  | R3 = 10
        instruction = {4'b0110, 2'b11, 2'b00, 2'b00, 6'd20};
        @(posedge clk); #1;
        check("LOAD back", dut.reg_bank.r3_data, 8'd10);

        // Restore R3 = 5
        instruction = {4'b0110, 2'b11, 2'b00, 2'b00, 6'd11};
        @(posedge clk); #1;

        // SUB R1, R2, R3      | 10 - 5 = 5
        instruction = {4'b0001, 2'b01, 2'b10, 2'b11, 3'b000, 3'b001};
        @(posedge clk); #1;
        check("SUB", dut.reg_bank.r1_data, 8'd5);

        // AND R1, R2, R3      | 1010 & 0101 = 0
        instruction = {4'b0001, 2'b01, 2'b10, 2'b11, 3'b000, 3'b010};
        @(posedge clk); #1;
        check("AND", dut.reg_bank.r1_data, 8'd0);

        // OR R1, R2, R3       | 1010 | 0101 = 15
        instruction = {4'b0001, 2'b01, 2'b10, 2'b11, 3'b000, 3'b011};
        @(posedge clk); #1;
        check("OR", dut.reg_bank.r1_data, 8'd15);

        // XOR R1, R2, R3      | 1010 ^ 0101 = 15
        instruction = {4'b0001, 2'b01, 2'b10, 2'b11, 3'b000, 3'b100};
        @(posedge clk); #1;
        check("XOR", dut.reg_bank.r1_data, 8'd15);

        // NOT R1, R2          | ~10 = 245
        instruction = {4'b0001, 2'b01, 2'b10, 2'b00, 3'b000, 3'b101};
        @(posedge clk); #1;
        check("NOT", dut.reg_bank.r1_data, 8'd245);

        // ---------------- Constants (Lesson 2) ----------------

        // LI R1, 200          | full 8-bit constant
        instruction = {4'b0010, 2'b01, 2'b00, 8'd200};
        @(posedge clk); #1;
        check("LI", dut.reg_bank.r1_data, 8'd200);

        // ADDI R1, R1, -1     | 200 - 1 = 199
        instruction = {4'b1101, 2'b01, 2'b01, 2'b00, 6'b111111};
        @(posedge clk); #1;
        check("ADDI -1", dut.reg_bank.r1_data, 8'd199);

        // LI R1, 200          | put it back for the BLT tests
        instruction = {4'b0010, 2'b01, 2'b00, 8'd200};
        @(posedge clk); #1;

        // ---------------- Jumps (Lessons 3 and 4) ----------------
        // Registers now: R1 = 200, R2 = 10, R3 = 5
        // Jumps and branches are combinational, so we check them before the next clock edge.

        // JMP 200             | target beyond the old 0-63 limit
        instruction = {4'b1000, 2'b00, 2'b00, 8'd200};
        #1;
        check("JMP pc_load", pc_load, 1);
        check("JMP target", pc_target, 8'd200);

        // JAL R0, 100 at pc = 50 | jumps to 100 and saves 51
        // (rd = R0 so the test registers are left alone)
        pc = 8'd50;
        instruction = {4'b0011, 2'b00, 2'b00, 8'd100};
        #1;
        check("JAL pc_load", pc_load, 1);
        check("JAL target", pc_target, 8'd100);
        @(posedge clk); #1;
        check("JAL link (R0 = pc + 1)", dut.reg_bank.r0_data, 8'd51);

        // JR R0               | jumps to the address in R0, which is 51
        instruction = {4'b0100, 2'b00, 2'b00, 8'd0};
        #1;
        check("JR pc_load", pc_load, 1);
        check("JR target", pc_target, 8'd51);

        // Clear R0 back to 0 (LI R0, 0)
        instruction = {4'b0010, 2'b00, 2'b00, 8'd0};
        @(posedge clk); #1;
        pc = 8'd0;

        // ---------------- Branches (Lessons 3 and 5) ----------------
        // Format: {opcode, rs2, rs1, target}

        // BEQ R3, R3, 150     | 5 == 5: taken
        instruction = {4'b1001, 2'b11, 2'b11, 8'd150};
        #1;
        check("BEQ taken", pc_load, 1);
        check("BEQ target", pc_target, 8'd150);

        // BEQ R2, R3, 150     | 10 == 5? no: not taken
        instruction = {4'b1001, 2'b11, 2'b10, 8'd150};
        #1;
        check("BEQ not taken", pc_load, 0);

        // BNE R2, R3, 150     | 10 != 5: taken
        instruction = {4'b0101, 2'b11, 2'b10, 8'd150};
        #1;
        check("BNE taken", pc_load, 1);

        // BNE R3, R3, 150     | 5 != 5? no: not taken
        instruction = {4'b0101, 2'b11, 2'b11, 8'd150};
        #1;
        check("BNE not taken", pc_load, 0);

        // BLT R2, R1, 150     | 10 < 200: taken
        instruction = {4'b1010, 2'b01, 2'b10, 8'd150};
        #1;
        check("BLT 10 < 200 taken", pc_load, 1);

        // BLT R1, R2, 150     | 200 < 10? no: not taken (the case a sign-bit check gets wrong)
        instruction = {4'b1010, 2'b10, 2'b01, 8'd150};
        #1;
        check("BLT 200 < 10 not taken", pc_load, 0);

        // BLT R3, R3, 150     | 5 < 5? no: not taken
        instruction = {4'b1010, 2'b11, 2'b11, 8'd150};
        #1;
        check("BLT 5 < 5 not taken", pc_load, 0);

        // ---------------- Summary ----------------
        $display("\n========== CPU DATAPATH DEBUG (last instruction) ==========");
        $display("Instruction:     %b", dut.instruction);
        $display("Opcode:          %b", dut.opcode);
        $display("Funct:           %b", dut.funct);

        $display("\n--- Control Unit ---");
        $display("Reg Write:       %b", dut.reg_write);
        $display("Mem Write:       %b", dut.mem_write);
        $display("ALU Src:         %b", dut.alu_src);
        $display("WB Sel:          %b", dut.wb_sel);
        $display("Imm Sel:         %b", dut.imm_sel);
        $display("RS2 From RD:     %b", dut.rs2_from_rd);
        $display("Branch Type:     %b", dut.branch_type);
        $display("Jump:            %b", dut.jump);
        $display("Jump Reg:        %b", dut.jump_reg);
        $display("ALU Control:     %b", dut.alu_control);

        $display("\n--- ALU ---");
        $display("Operand A:       %d", dut.read_data_a);
        $display("Operand B:       %d", dut.alu_operand_b);
        $display("Result:          %d", dut.alu_result);
        $display("Zero:            %b", dut.zero);
        $display("LT:              %b", dut.lt);

        $display("\n--- PC Control ---");
        $display("Branch Taken:    %b", dut.branch_taken);
        $display("PC Load:         %b", pc_load);
        $display("PC Target:       %d", pc_target);
        $display("============================================================\n");

        $display("R0: %d | R1: %d | R2: %d | R3: %d",
            dut.reg_bank.r0_data, dut.reg_bank.r1_data,
            dut.reg_bank.r2_data, dut.reg_bank.r3_data);

        if (failures == 0) $display("\nALL TESTS PASSED");
        else $display("\n%0d TEST(S) FAILED", failures);

        $finish;
    end
endmodule
