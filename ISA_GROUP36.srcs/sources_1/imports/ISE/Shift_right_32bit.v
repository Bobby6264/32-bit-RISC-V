`timescale 1ns / 1ps

module Shift_right_32bit(
    input [31:0] A,            // 32-bit input A
    input [31:0] B,            // 32-bit input B (shift amount)
    output [31:0] shifted_result  // 32-bit shifted result
);

    // Check if B is greater than or equal to 32 by checking bits B[31:5]
    wire B_is_large;
    assign B_is_large = B[31] | B[30] | B[29] | B[28] | B[27] | B[26] | 
                        B[25] | B[24] | B[23] | B[22] | B[21] | B[20] | 
                        B[19] | B[18] | B[17] | B[16] | B[15] | B[14] | 
                        B[13] | B[12] | B[11] | B[10] | B[9]  | B[8]  | 
                        B[7]  | B[6];

    // If B is greater than or equal to 32, output 0; else shift A right by B[4:0]
    assign shifted_result = B_is_large ? 32'b0 : (A >> B[4:0]);

endmodule
