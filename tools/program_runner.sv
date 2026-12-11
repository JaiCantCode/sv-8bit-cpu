// program_runner: loads an assembled .hex file into the CPU and runs it until HALT.
// Usage (through run_prog.sh):
//   vvp sim/program_runner.vvp +prog=programs/countdown.hex
module program_runner;
    logic clk = 0;
    logic rst = 0;
    logic halted, out_valid;
    logic [7:0] out_data;
    string prog;

    cpu_top dut (
        .clk      (clk),
        .rst      (rst),
        .halted   (halted),
        .out_valid(out_valid),
        .out_data (out_data)
    );

    always #5 clk = ~clk;

    // Print every value the program sends to the output port
    always @(posedge clk) if (out_valid) $display("OUT: %0d", out_data);

    initial begin
        if (!$value$plusargs("prog=%s", prog)) begin
            $display("usage: vvp sim/program_runner.vvp +prog=programs/file.hex");
            $finish;
        end
        #1;
        $readmemh(prog, dut.im.memory);
        #12;
        rst = 1;
        wait (halted);
        repeat (2) @(posedge clk);   // let the last OUT get printed
        $display("Halted at pc = %0d", dut.address);
        $finish;
    end

    // Stops if the program never reaches HALT
    initial begin
        #100000;
        $display("TIMEOUT: no HALT after 10000 cycles (pc = %0d)", dut.address);
        $finish;
    end
endmodule
