module BinToBCD(
	input [6:0] Bin,
	output reg [3:0] tens,
	output reg [3:0] units);
	
	integer i;
	
	always @(*) begin
	
		tens = 0;
		units = 0;
		for (i=6; i>=0; i = i-1) begin
			
			if (units >= 5)
				units = units + 3;
			if (tens >= 5)
				tens = tens + 3;
			
			tens = tens*2 + units[3];
			units = units*2 + Bin[i];
			
		end
	end
	
	endmodule
	