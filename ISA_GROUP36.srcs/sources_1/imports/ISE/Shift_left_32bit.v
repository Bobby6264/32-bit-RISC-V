`timescale 1ns / 1ps

module Shift_left_32bit (
    input [31:0] A,             // 32-bit input A
    input [31:0] B,             // 32-bit input B
    output [31:0] shifted_result // 32-bit shifted result
);

    // Check if B is 32 or greater by checking each bit from B[5] to B[31]
    wire B_is_large;
    assign B_is_large = B[31] | B[30] | B[29] | B[28] | B[27] | B[26] | 
                        B[25] | B[24] | B[23] | B[22] | B[21] | B[20] | 
                        B[19] | B[18] | B[17] | B[16] | B[15] | B[14] | 
                        B[13] | B[12] | B[11] | B[10] | B[9]  | B[8]  | 
                        B[7]  | B[6];

    // If B is 32 or larger, output 0, else shift A left by B[4:0]
    assign shifted_result = B_is_large ? 32'b0 : (A << B[4:0]);

endmodule
