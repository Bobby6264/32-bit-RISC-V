`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:50:26 10/02/2024 
// Design Name: 
// Module Name:    SGT_32bit 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: This module compares two 32-bit numbers and sets the output 
//              to 32-bit value, with the least significant bit set to 1 
//              if the first number is greater than the second number, and 
//              0 elsewhere.
//
// Dependencies: Subtract_32bit module (for performing subtraction).
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module SGT_32bit(
    input [31:0] A,       // 32-bit input A
    input [31:0] B,       // 32-bit input B
    output reg [31:0] result     // Output: 32-bit value, with least significant bit set if A > B
);

    wire [31:0] sub_result;  // Subtraction result of A - B
    wire carry_out;          // Carry output from the subtraction (not used directly here)
    
    // Instantiate the Subtract_32bit module to perform A - B
    Subtract_32bit subtract (
        .a(A), 
        .b(B), 
        .sub(sub_result)
    );
    
    // Set the result to 32-bit value
    always @(*) begin
        if (sub_result[31] == 1'b0) begin
            result = 32'b1;  // Set least significant bit to 1 if A is greater than B
        end else begin
            result = 32'b0;  // Set all bits to 0 if A is less than or equal to B
        end
    end
    
endmodule
