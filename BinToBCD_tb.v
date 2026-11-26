`timescale 1ns/1ps
module BinToBCD_tb;

	reg [6:0] Bin;
	wire [3:0] tens;
	wire [3:0] units;
	
	reg [3:0] expTens;
	reg [3:0] expUnits;
	
	integer i, errors;
	
	BinToBCD uut(.Bin(Bin),.tens(tens),.units(units));
	
	initial begin
		errors = 0;
		for (i=0; i<=64; i=i+1) begin
			Bin = i;
			expTens = i/10;
			expUnits = i%10;
			#1;
			if (tens !== expTens || units !== expUnits) begin
				$display("Error; Bin=%b => expected: BCDtens = %b , got %b ; BCDunits = %b , got %b",
							Bin, expTens, tens, expUnits, units);
				errors = errors + 1;
			end
		end
		
		$display("BinToBCD test done; %0d errors found",errors);
		$stop;
	end
	
	endmodule
		
		
	