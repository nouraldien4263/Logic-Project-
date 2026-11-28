module Alu (
    input  [3:0] A,
    input  [3:0] B,
    input  [1:0] S,
    output reg [7:0] R,
    output reg [3:0] Rem,
    output SF,
    output ZF,
    output DZF
);

    wire [7:0] sum, diff, prod, quot;
    wire [3:0] rem_d;

    AddSub u_add (.A(A), .B(B), .Sub(1'b0), .Result(sum));
    AddSub u_sub (.A(A), .B(B), .Sub(1'b1), .Result(diff));
    Multiplier    u_mul (.A(A), .B(B), .P(prod));
    Div    u_div (.A(A), .B(B), .Q(quot), .Rem(rem_d));

    always @(*) begin
        case (S)
            2'b00:   begin R = prod; Rem = 4'b0000; end
            2'b01:   begin R = quot; Rem = rem_d;   end
            2'b10:   begin R = sum;  Rem = 4'b0000; end
            default: begin R = diff; Rem = 4'b0000; end
        endcase
    end

    assign SF  = R[7];
    assign ZF  = (R == 8'b0);
    assign DZF = (S == 2'b01) && (B == 4'b0000);

endmodule