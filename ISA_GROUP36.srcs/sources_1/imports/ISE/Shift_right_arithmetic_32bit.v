`timescale 1ns / 1ps

module Shift_right_arithmetic_32bit(
    input [31:0] A,      // 32-bit input to be shifted
    input B,             // 1-bit input to control the shift (0 = no shift, 1 = shift)
    output [31:0] shifted_result // 32-bit shifted result
);

    // If B = 1, perform an arithmetic right shift by 1 (replicate the MSB); if B = 0, output A unchanged.
    assign shifted_result = (B == 1'b1) ? {A[31], A[31:1]} : A;

endmodule
