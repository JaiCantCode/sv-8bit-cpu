module cpu_datapath_tb;
    logic clk;
    logic rst;
    logic [15:0] instruction;

    cpu_datapath dut (
        .clk        (clk),
        .rst        (rst),
        .instruction(instruction)
    );

    always #5 clk = ~clk;
    initial begin
        clk = 1'b0;
        rst = 1'b0;
        instruction = 16'b0;
        @(posedge clk); #1;

        // Initialize data memory
        dut.data_mem.memory[10] = 8'd10;
        dut.data_mem.memory[11] = 8'd5;

        @(posedge clk); #1;
        rst = 1'b1;
        @(posedge clk); #1;

        // LOAD R2, [R0 + 10]
        instruction = {4'b0110, 2'b10, 2'b00, 2'b00, 6'd10};
        @(posedge clk); #1;

        // LOAD R3, [R0 + 11]
        instruction = {4'b0110, 2'b11, 2'b00, 2'b00, 6'd11};
        @(posedge clk); #1;

        // ADD R1, R2, R3
        instruction = {4'b0001, 2'b01, 2'b10, 2'b11, 6'b000000};
        @(posedge clk); #1;

        // STORE R2, [R0 + 20]
        instruction = {4'b0111, 2'b10, 2'b00, 2'b00, 6'd20};
        @(posedge clk); #1;

        $display("STORE TEST");
        $display("Memory[20]: %d", dut.data_mem.memory[20]);

        // LOAD R3, [R0 + 20]
        instruction = {4'b0110, 2'b11, 2'b00, 2'b00, 6'd20};
        @(posedge clk); #1;

        $display("\nLOAD TEST");
        $display("Memory[20]: %d", dut.data_mem.memory[20]);
        $display("R3:         %d", dut.reg_bank.r3_data);

        // Restore R3 = 5
        instruction = {4'b0110, 2'b11, 2'b00, 2'b00, 6'd11};
        @(posedge clk); #1;

        // SUB R1, R2, R3
        instruction = {4'b0010, 2'b01, 2'b10, 2'b11, 6'b000000};
        @(posedge clk); #1;

        $display("\nSUB TEST");
        $display("Operand A:  %d", dut.read_data_a);
        $display("Operand B:  %d", dut.read_data_b);
        $display("ALU Result: %d", dut.alu_result);
        $display("R1:         %d", dut.reg_bank.r1_data);

        // AND R1, R2, R3
        instruction = {4'b0011, 2'b01, 2'b10, 2'b11, 6'b000000};
        @(posedge clk); #1;

        $display("\nAND TEST");
        $display("Operand A:  %d", dut.read_data_a);
        $display("Operand B:  %d", dut.read_data_b);
        $display("ALU Result: %d", dut.alu_result);
        $display("R1:         %d", dut.reg_bank.r1_data);

        // OR R1, R2, R3
        instruction = {4'b0100, 2'b01, 2'b10, 2'b11, 6'b000000};
        @(posedge clk); #1;

        $display("\nOR TEST");
        $display("Operand A:  %d", dut.read_data_a);
        $display("Operand B:  %d", dut.read_data_b);
        $display("ALU Result: %d", dut.alu_result);
        $display("R1:         %d", dut.reg_bank.r1_data);

        // XOR R1, R2, R3
        instruction = {4'b0101, 2'b01, 2'b10, 2'b11, 6'b000000};
        @(posedge clk); #1;

        $display("\nXOR TEST");
        $display("Operand A:  %d", dut.read_data_a);
        $display("Operand B:  %d", dut.read_data_b);
        $display("ALU Result: %d", dut.alu_result);
        $display("R1:         %d", dut.reg_bank.r1_data);

        $display("\n========== CPU DATAPATH DEBUG ==========");

        $display("Instruction:     %b", dut.instruction);
        $display("Opcode:          %b", dut.opcode);

        // Control Signals
        $display("\n--- Control Unit ---");
        $display("Reg Write:       %b", dut.reg_write);
        $display("Mem Write:       %b", dut.mem_write);
        $display("ALU Src:         %b", dut.alu_src);
        $display("Mem To Reg:      %b", dut.mem_to_reg);
        $display("Branch:          %b", dut.branch);
        $display("Jump:            %b", dut.jump);
        $display("ALU Control:     %b", dut.alu_control);

        // Register Bank
        $display("\n--- Register Bank ---");
        $display("Write Address:   %d", dut.write_address);
        $display("Read Address A:  %d", dut.read_address_a);
        $display("Read Address B:  %d", dut.read_address_b);
        $display("Read Data A:     %d", dut.read_data_a);
        $display("Read Data B:     %d", dut.read_data_b);
        $display("Write Data:      %d", dut.write_data);

        // ALU
        $display("\n--- ALU ---");
        $display("ALU Operand A:   %d", dut.read_data_a);
        $display("ALU Operand B:   %d", dut.alu_operand_b);
        $display("ALU Result:      %d", dut.alu_result);

        // Immediate Generator
        $display("\n--- Immediate ---");
        $display("Immediate:       %d", dut.immediate);

        // Data Memory
        $display("\n--- Data Memory ---");
        $display("Memory Address:  %d", dut.alu_result);
        $display("Memory Write:    %b", dut.mem_write);
        $display("Memory Data:     %d", dut.memory_data);

        // Writeback
        $display("\n--- Writeback ---");
        $display("Mem To Reg:      %b", dut.mem_to_reg);
        $display("Final Write Data:%d", dut.write_data);

        $display("========================================\n");

        $display("R0: %d", dut.reg_bank.r0_data);
        $display("R1: %d", dut.reg_bank.r1_data);
        $display("R2: %d", dut.reg_bank.r2_data);
        $display("R3: %d", dut.reg_bank.r3_data);

        $finish;
    end
endmodule
