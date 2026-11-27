`timescale 1ns/1ps

module Multiplier_tb;
    reg  signed [3:0] A;
    reg  signed [3:0] B;
    wire signed [7:0] P;

    reg  signed [7:0] expected;
    integer i, j, errors;

    Multiplier uut (
        .A(A),
        .B(B),
        .P(P)
    );

    initial begin
        errors = 0;

        // Exhaustively test all 16 x 16 = 256 signed combinations (includes -8 * -8 = +64)
        for (i = -8; i <= 7; i = i + 1) begin
            for (j = -8; j <= 7; j = j + 1) begin
                A = i[3:0];
                B = j[3:0];
                expected = i * j;
                #1;
                if (P !== expected) begin
                    $display("ERROR: A=%0d (%b), B=%0d (%b) -> got P=%0d (%b), expected %0d (%b)",
                             $signed(A), A, $signed(B), B, $signed(P), P, $signed(expected), expected);
                    errors = errors + 1;
                end
            end
        end

        $display("Multiplier test done; %0d errors found.", errors);
        $stop;
    end
endmodule