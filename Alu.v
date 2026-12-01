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

  // ---------------- Display chain (internal only) ----------------
	  wire [6:0] r_mag;
	  wire       r_neg;
	  wire [3:0] r_tens, r_units;
	  wire [6:0] seg_r_tens, seg_r_units;

	  Magnitude   u_mag_r     (.X(R), .Mag(r_mag), .Neg(r_neg));
	  BinToBCD    u_bcd_r     (.Bin(r_mag), .tens(r_tens), .units(r_units));
	  Decoder7447 u_seg_r_t   (.BCD(r_tens),  .Seg(seg_r_tens));
	  Decoder7447 u_seg_r_u   (.BCD(r_units), .Seg(seg_r_units));

	  // Rem: sign-extend to 8 bits so the same Magnitude block works
	  wire [6:0] rem_mag;
	  wire       rem_neg;
	  wire [6:0] seg_rem;

	  Magnitude   u_mag_rem   (.X({{4{Rem[3]}}, Rem}), .Mag(rem_mag), .Neg(rem_neg));
	  Decoder7447 u_seg_rem   (.BCD(rem_mag[3:0]), .Seg(seg_rem));
  endmodule