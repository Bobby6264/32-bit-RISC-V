`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.10.2024 15:45:35
// Design Name: 
// Module Name: Mux_2to1_5bit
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


module Mux_2to1_5bit(output [4:0] out, input [4:0] in_0, input [4:0] in_1, input contr);
    assign out = (contr == 0)?(in_0):(in_1);
endmodule
