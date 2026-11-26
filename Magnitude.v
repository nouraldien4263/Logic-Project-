module Magnitude(
	input [7:0] X,
	output reg [6:0] Mag,
	output reg Neg);
	
	always @(*) begin
		if (X[7]) begin
			Neg = 1;
			Mag = ~X[6:0] +1;
		end
		else begin
			Neg = 0;
			Mag = X[6:0];
		end
	end
	
	endmodule