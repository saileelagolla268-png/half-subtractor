`timescale 1ns/1ps

module half_subtractor_tb;

    reg a;
    reg b;

    wire difference;
    wire borrow;

    // Instantiate the Design Under Test
    half_subtractor dut (
        .a(a),
        .b(b),
        .difference(difference),
        .borrow(borrow)
    );

    initial begin

        // Generate waveform
        $dumpfile("half_subtractor.vcd");
        $dumpvars(0, half_subtractor_tb);

        $display("==============================================");
        $display("          HALF SUBTRACTOR TESTBENCH");
        $display("==============================================");
        $display(" A | B | Difference | Borrow");
        $display("----------------------------------------------");

        // Test 1: 0 - 0
        a = 1'b0;
        b = 1'b0;
        #10;

        $display(" %b | %b |     %b      |   %b",
                 a, b, difference, borrow);

        // Test 2: 0 - 1
        a = 1'b0;
        b = 1'b1;
        #10;

        $display(" %b | %b |     %b      |   %b",
                 a, b, difference, borrow);

        // Test 3: 1 - 0
        a = 1'b1;
        b = 1'b0;
        #10;

        $display(" %b | %b |     %b      |   %b",
                 a, b, difference, borrow);

        // Test 4: 1 - 1
        a = 1'b1;
        b = 1'b1;
        #10;

        $display(" %b | %b |     %b      |   %b",
                 a, b, difference, borrow);

        $display("----------------------------------------------");
        $display("Simulation completed successfully.");

        $finish;

    end

endmodule
