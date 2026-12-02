module Multiplier (
    input  wire [3:0] MA,
    input  wire [3:0] MB,
    input  wire       SA,
    input  wire       SB,
    output wire [6:0] MUL_M,
    output wire       MUL_N
);
    assign MUL_M = MA * MB;   // Unsigned magnitude (max 8 * 8 = 64)
    assign MUL_N = SA ^ SB;   // Sign bit (1 if negative)
endmodule