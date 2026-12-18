`timescale 1ns / 1ps

module Subtract_32bit(a, b, sub);
    input [31:0] a;
    input [31:0] b;
    output [31:0] sub;
    
    wire [31:0] negb, plusb;
    wire [31:0] one;
    wire carry;
    
    // Define the constant '1' for two's complement negation
    assign one = 32'b00000000000000000000000000000001;
    
    // Instantiate the 32-bit NOT gate to get the bitwise negation of b
    Not_32_bit not_b (
        .A(b),
        .out(negb)
    );
    
    // Add 1 to the negated b to get two's complement
    Adder_32bit add1 (
        .a(negb), 
        .b(one), 
        .cin(1'b0), 
        .sum(plusb), 
        .cout(carry)
    );
    
    // Perform the subtraction by adding a and the two's complement of b
    Adder_32bit final_sub (
        .a(a), 
        .b(plusb), 
        .cin(1'b0), 
        .sum(sub), 
        .cout()
    );

endmodule
