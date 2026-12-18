`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.10.2024 15:44:38
// Design Name: 
// Module Name: Mux_3to1_5bit
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Mux_3to1_5bit(output [4:0] out, input [4:0] in_0, input [4:0] in_1, input [4:0] in_2, input [1:0] contr);
    assign out = ((contr == 0)?(in_0):((contr == 1)?(in_1):(in_2)));
endmodule