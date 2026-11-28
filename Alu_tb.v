`timescale 1ns/1ps

module Alu_tb;

    reg  [3:0] A, B;
    reg  [1:0] S;
    wire [7:0] R;
    wire [3:0] Rem;
    wire SF, ZF, DZF;

    Alu dut (
        .A(A),
        .B(B),
        .S(S),
        .R(R),
        .Rem(Rem),
        .SF(SF),
        .ZF(ZF),
        .DZF(DZF)
    );

    integer i, j, k, eR, eRem, eDZF, errors;

    initial begin
        errors = 0;
        for (k = 0; k < 4; k = k + 1)
            for (i = -8; i < 8; i = i + 1)
                for (j = -8; j < 8; j = j + 1) begin
                    A = i; B = j; S = k;
                    #10;
                    eRem = 0; eDZF = 0;
                    case (k)
                        0: eR = i * j;
                        1: if (j == 0) begin eR = 0; eDZF = 1; end
                           else begin eR = i / j; eRem = i % j; end
                        2: eR = i + j;
                        3: eR = i - j;
                    endcase
                    if ($signed(R) !== eR || $signed(Rem) !== eRem ||
                        SF !== (eR < 0) || ZF !== (eR == 0) || DZF !== eDZF) begin
                        errors = errors + 1;
                        $display("FAIL S=%b A=%0d B=%0d | R=%0d (exp %0d) Rem=%0d (exp %0d) SF=%b ZF=%b DZF=%b",
                                 S, i, j, $signed(R), eR, $signed(Rem), eRem, SF, ZF, DZF);
                    end
                end
        $display("Finished: 1024 cases, %0d errors", errors);
        $finish;
    end

endmodule