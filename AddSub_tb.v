`timescale 1ns/1ps
module AddSub_tb;
// 1. Signals to drive the module's inputs (reg) and read its output (wire)
	reg[3:0] A,B;
	reg Sub;
	wire [7:0] Result;
	
	reg signed [7:0] expected; // the correct answer, for comparison
	integer i,j,k,errors;
	
	// 2. Connect the module under test (uut)
	AddSub uut(.A(A),.B(B),.Sub(Sub),.Result(Result));
	
	// 3. Apply inputs and check outputs
	initial begin
		errors = 0;
		for (k=0; k<2; k=k+1)
			for (i=0; i<16; i=i+1)
				for (j=0; j<16; j=j+1) begin
					Sub=k; A=i; B=j;
					expected = Sub? $signed(A)-$signed(B) : $signed(A)+$signed(B);
					#1;
					if (expected !== $signed(Result)) begin
						$display("Error; A=%0d B=%0d Sub=%0d => expected = %0d , got %0d",
							$signed(A), $signed(B), Sub, expected, $signed(Result));
						errors = errors + 1;
					end
				end
		$display("AddSub test done; %0d errors found",errors);
		$stop;
	end
						
endmodule