`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:50:26 10/02/2024 
// Design Name: 
// Module Name:    Hamming_Weight 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: This module computes the Hamming Weight (number of 1's) of a
//              32-bit input without using loops.
//
// Dependencies: None
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module Hamming_Weight(
    input [31:0] A,       // 32-bit input
    output [31:0] count // 6-bit output to hold the count (32 max)
);

    wire [15:0] group_16;
    wire [7:0] group_8;
    wire [3:0] group_4;
    wire [1:0] group_2;
    wire [5:0] temp;

    // Sum pairs of bits
    assign group_16[0] = A[0] + A[1];
    assign group_16[1] = A[2] + A[3];
    assign group_16[2] = A[4] + A[5];
    assign group_16[3] = A[6] + A[7];
    assign group_16[4] = A[8] + A[9];
    assign group_16[5] = A[10] + A[11];
    assign group_16[6] = A[12] + A[13];
    assign group_16[7] = A[14] + A[15];
    assign group_16[8] = A[16] + A[17];
    assign group_16[9] = A[18] + A[19];
    assign group_16[10] = A[20] + A[21];
    assign group_16[11] = A[22] + A[23];
    assign group_16[12] = A[24] + A[25];
    assign group_16[13] = A[26] + A[27];
    assign group_16[14] = A[28] + A[29];
    assign group_16[15] = A[30] + A[31];

    // Sum groups of four bits
    assign group_8[0] = group_16[0] + group_16[1];
    assign group_8[1] = group_16[2] + group_16[3];
    assign group_8[2] = group_16[4] + group_16[5];
    assign group_8[3] = group_16[6] + group_16[7];
    assign group_8[4] = group_16[8] + group_16[9];
    assign group_8[5] = group_16[10] + group_16[11];
    assign group_8[6] = group_16[12] + group_16[13];
    assign group_8[7] = group_16[14] + group_16[15];

    // Sum groups of eight bits
    assign group_4[0] = group_8[0] + group_8[1];
    assign group_4[1] = group_8[2] + group_8[3];
    assign group_4[2] = group_8[4] + group_8[5];
    assign group_4[3] = group_8[6] + group_8[7];

    // Sum groups of sixteen bits
    assign group_2[0] = group_4[0] + group_4[1];
    assign group_2[1] = group_4[2] + group_4[3];

    // Sum final two groups to get the total count
    assign temp = group_2[0] + group_2[1];
    assign count = {26'b0,temp};

endmodule
