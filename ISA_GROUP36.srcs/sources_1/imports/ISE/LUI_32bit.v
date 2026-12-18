`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:50:26 10/02/2024 
// Design Name: 
// Module Name:    LUI_32bit 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: This module performs the LUI (Load Upper Immediate) operation,
//              where the 16-bit immediate is shifted left by 16 bits to create
//              a 32-bit result.
//
// Dependencies: None
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module LUI_32bit(
    input [31:0] B,  // 16-bit immediate value
    output [31:0] result     // 32-bit result
);

    // Shift the immediate value left by 16 bits and concatenate with 16'b0
    assign result = {B[31:16], 16'b0};

endmodule
