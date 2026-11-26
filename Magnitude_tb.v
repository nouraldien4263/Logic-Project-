`timescale 1ns/1ps
module Magnitude_tb;

	reg [7:0] X;
	wire [6:0] Mag;
	wire Neg;
	
	reg [6:0] expMag;
	reg expNeg;
	
	integer i, errors;
	
	Magnitude uut (.X(X),.Mag(Mag),.Neg(Neg));
	
	initial begin
		errors = 0;
		for (i=0; i<256 ; i = i+1) begin
			X = i;
			
			if ($signed(X) < 0) begin
				expMag = -$signed(X);
				expNeg = 1;
			end
			else begin
				expMag = $signed(X);
				expNeg = 0;
			end
			
			#1;
			if (expMag !== Mag || expNeg !== Neg) begin
				errors = errors + 1;
				$display("Error; X=%0d => expected: Mag = %0d , got %0d ; Neg = %0d , got %0d",
				$signed(X), expMag, Mag, expNeg, Neg);
			end
		end
		$display("Magnitude test done; %0d errors found",errors);
		$stop;
end
endmodule
			