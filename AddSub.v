module AddSub (
    input  [3:0] A,        // 4-bit signed operand
    input  [3:0] B,        // 4-bit signed operand
    input  Sub,      		// 0 = add, 1 = subtract
    output [7:0] Result    // 8-bit signed result
);
    // Steps 1 and 2: sign-extend to 5 bits, invert B when subtracting
    wire [4:0] a5 = {A[3], A};
    wire [4:0] b5 = {B[3], B} ^ {5{Sub}};

    // Step 3: add, with Sub as the carry-in (A + ~B + 1 for subtraction)
    wire [4:0] s5 = a5 + b5 + Sub;

    // Step 4: sign-extend the 5-bit sum to 8 bits
    assign Result = {{3{s5[4]}}, s5};
endmodule 