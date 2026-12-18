`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:47:27 10/02/2024 
// Design Name: 
// Module Name:    Increment_by4_32bit 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module Increment_by4_32bit(
    input [31:0] in,       // 32-bit input to be incremented
    output [31:0] out,     // 32-bit output incremented by 1
    output carry_out       // Carry-out to detect overflow
);

    wire cin = 1'b0;       // No carry-in for the increment
    wire cout;             // Carry-out from the adder
    wire [31:0] one = 32'b00000000000000000000000000000100; // 32-bit constant '4'
    
    // Instantiate the 32-bit adder to perform in + 4
    Adder_32bit add32(
        .a(in), 
        .b(one), 
        .cin(cin), 
        .sum(out), 
        .cout(carry_out)
    );

endmodule
