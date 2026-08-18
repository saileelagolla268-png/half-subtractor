`timescale 1ns/1ps

module half_subtractor (
    input  wire a,
    input  wire b,
    output wire difference,
    output wire borrow
);

    // Difference = A XOR B
    assign difference = a ^ b;

    // Borrow = NOT A AND B
    assign borrow = (~a) & b;

endmodule
