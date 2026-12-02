`timescale 1ns/1ps

module Multiplier (
    input  wire signed [3:0] A,
    input  wire signed [3:0] B,
    output wire signed [7:0] P
);
    // 4-bit signed x 4-bit signed produces at most 8 bits (-8 * -8 = +64, -8 * 7 = -56)
    assign P = A * B;
endmodule