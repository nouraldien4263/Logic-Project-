module Div (
    input [3:0] A, // 4-bit dividend
    input [3:0] B, // 4-bit divisor
    output reg [7:0] Q, // 8-bit quotient
    output reg [3:0] Rem // 4-bit remainder
);

//verilog code tips:
//1 -always @(*) begin ... end :Re-evaluates all statements inside whenever any input changes (* = auto-sensitivity list).    
//2 x = y + 4'd1; : Evaluates lines top-to-bottom inside always @(*). Always use = (never <=) for combinational logic.
//3 out = cond ? val_if_1 : val_if_0;  : Builds a 2-to-1 multiplexer. Great for taking 2's complement when a sign bit is 1.
//4 {p_rem[3:0], abs_A[i]}  :Glues bits together side-by-side. Here, a 4-bit bus + 1 bit becomes a 5-bit value (a left-shift).
// 4'b0000, 8'd0, 4'd1 : <width>'<base><value> (b = binary, d = decimal). Always specify width to avoid bit-truncation warnings.

reg [3:0] abs_A; //4-bit absolute value of A
reg [3:0] abs_B; //4-bit absolute value of B
reg [3:0] abs_Q; //4-bit absolute value of Q
reg [4:0] p_rem; //5-bit partial remainder
integer i; //loop index


always @(*) begin

        Q = 8'd0;
        Rem = 4'd0;
        abs_A  = 4'd0;
        abs_B  = 4'd0;
        abs_Q  = 4'd0;
        p_rem  = 5'd0;

        if (B != 4'b0000) begin //avoid divide by zero
            abs_A = A[3] ? (~A + 4'd1) : A; // absolute value of A
            abs_B = B[3] ? (~B + 4'd1) : B; // absolute value of B

            for (i = 3; i >= 0; i = i - 1) begin
                p_rem = {p_rem[3:0], abs_A[i]}; //left-shift partial remainder and bring in next bit of A
                if (p_rem >= {1'b0, abs_B}) begin
                  p_rem = p_rem - {1'b0, abs_B};
                    abs_Q[i] = 1'b1; //set quotient bit to 1
                end else begin
                    abs_Q[i] = 1'b0; //set quotient bit to 0
                end
            end

            Rem = p_rem[3:0]; //assign remainder

            //determine sign of quotient and remainder
            Q = (A[3] ^ B[3]) ? (~{4'd0, abs_Q} + 8'd1) : {4'd0, abs_Q}; //if signs differ, take two's complement of quotient
            Rem = A[3] ? (~Rem + 4'd1) : Rem; //if A is negative, take two's complement of remainder

        end else begin
            Q = 8'd0; //if divisor is zero, set quotient to zero
            Rem = 4'd0;//remainder to zero
           



        end

end 

endmodule