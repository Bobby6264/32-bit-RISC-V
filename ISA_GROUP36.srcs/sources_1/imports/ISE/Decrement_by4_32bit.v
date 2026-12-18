`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:50:26 10/02/2024 
// Design Name: 
// Module Name:    Decrement_by4_32bit 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: This module decrements a 32-bit input by 4.
//
// Dependencies: Subtract_32bit module.
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module Decrement_by4_32bit(
    input [31:0] in,      // 32-bit input number
    output [31:0] out     // 32-bit result after decrementing by 4
);

    wire [31:0] four = 32'b00000000000000000000000000000100; // 32-bit constant '4'
    
    // Instantiate Subtract_32bit to subtract 4 from the input
    Subtract_32bit subtract4 (
        .a(in), 
        .b(four), 
        .sub(out)
    );

endmodule
