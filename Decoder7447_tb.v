
`timescale 1ns/1ps

module Decoder7447_tb;

    reg  [3:0] BCD;
    wire [6:0] Seg;

    reg  [6:0] expected;
    integer i;
    integer errors;

    Decoder7447 uut (
        .BCD(BCD),
        .Seg(Seg)
    );

    initial begin
        errors = 0;

        // Test all 16 possible BCD inputs
        for (i = 0; i < 16; i = i + 1) begin

            BCD = i[3:0];

            case (i)
                0: expected = 7'b0000001;
                1: expected = 7'b1001111;
                2: expected = 7'b0010010;
                3: expected = 7'b0000110;
                4: expected = 7'b1001100;
                5: expected = 7'b0100100;
                6: expected = 7'b0100000;
                7: expected = 7'b0001111;
                8: expected = 7'b0000000;
                9: expected = 7'b0000100;
                default: expected = 7'b1111111; // for invalid BCD inputs (10-15)
            endcase

            #1;

            if (Seg !== expected) begin
                $display("ERROR: BCD=%b -> Seg=%b, expected=%b",
                         BCD, Seg, expected);
                errors = errors + 1;
            end
            else begin
                $display("PASS: BCD=%b -> Seg=%b", BCD, Seg);
            end

        end

        if (errors == 0)
            $display("PASS: All 16 test cases passed!");
        else
            $display("FAIL: %0d errors found.", errors);

        $stop;
    end

endmodule
