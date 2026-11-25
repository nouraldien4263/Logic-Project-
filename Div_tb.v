`timescale 1ns/1ps

module Div_tb;

    // 1. Inputs to Div are 'reg', outputs from Div are 'wire'
    reg  signed [3:0] A;
    reg  signed [3:0] B;
    wire signed [7:0] Q;
    wire signed [3:0] Rem;

    // 2. Connect your Div module (Unit Under Test)
    Div uut (
        .A(A),
        .B(B),
        .Q(Q),
        .Rem(Rem)
    );

    // 3. Apply test cases every 10ns and print results
    initial begin
        $monitor("Time=%0t | A=%0d, B=%0d --> Q=%0d, Rem=%0d", $time, A, B, Q, Rem);

        A =  4'sd7; B =  4'sd3; #10; // Expect Q =  2, Rem =  1
        A =  4'sd7; B = -4'sd3; #10; // Expect Q = -2, Rem =  1
        A = -4'sd7; B =  4'sd3; #10; // Expect Q = -2, Rem = -1
        A = -4'sd7; B = -4'sd3; #10; // Expect Q =  2, Rem = -1
        A = -4'sd8; B = -4'sd1; #10; // Expect Q =  8, Rem =  0 (8-bit overflow check)
        A = -4'sd8; B =  4'sd1; #10; // Expect Q = -8, Rem =  0
        A =  4'sd5; B =  4'sd0; #10; // Expect Q =  0, Rem =  0 (divide by zero)
        A = -4'sd8; B =  4'sd0; #10; // Expect Q =  0, Rem =  0 (divide by zero)

        $stop;
    end

endmodule