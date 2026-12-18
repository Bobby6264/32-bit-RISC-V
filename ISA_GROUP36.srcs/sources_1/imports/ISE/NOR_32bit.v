`timescale 1ns / 1ps

module Nor_32_bit(
    input [31:0] A, B,
    output [31:0] out
    );
    
    wire [31:0] or_out; // Intermediate wire to hold the OR results

    // Declare 32 individual OR gates
    or o0 (or_out[0], A[0], B[0]);
    or o1 (or_out[1], A[1], B[1]);
    or o2 (or_out[2], A[2], B[2]);
    or o3 (or_out[3], A[3], B[3]);
    or o4 (or_out[4], A[4], B[4]);
    or o5 (or_out[5], A[5], B[5]);
    or o6 (or_out[6], A[6], B[6]);
    or o7 (or_out[7], A[7], B[7]);
    or o8 (or_out[8], A[8], B[8]);
    or o9 (or_out[9], A[9], B[9]);
    or o10 (or_out[10], A[10], B[10]);
    or o11 (or_out[11], A[11], B[11]);
    or o12 (or_out[12], A[12], B[12]);
    or o13 (or_out[13], A[13], B[13]);
    or o14 (or_out[14], A[14], B[14]);
    or o15 (or_out[15], A[15], B[15]);
    or o16 (or_out[16], A[16], B[16]);
    or o17 (or_out[17], A[17], B[17]);
    or o18 (or_out[18], A[18], B[18]);
    or o19 (or_out[19], A[19], B[19]);
    or o20 (or_out[20], A[20], B[20]);
    or o21 (or_out[21], A[21], B[21]);
    or o22 (or_out[22], A[22], B[22]);
    or o23 (or_out[23], A[23], B[23]);
    or o24 (or_out[24], A[24], B[24]);
    or o25 (or_out[25], A[25], B[25]);
    or o26 (or_out[26], A[26], B[26]);
    or o27 (or_out[27], A[27], B[27]);
    or o28 (or_out[28], A[28], B[28]);
    or o29 (or_out[29], A[29], B[29]);
    or o30 (or_out[30], A[30], B[30]);
    or o31 (or_out[31], A[31], B[31]);

    // Declare 32 individual NOT gates to invert the OR results
    not n0 (out[0], or_out[0]);
    not n1 (out[1], or_out[1]);
    not n2 (out[2], or_out[2]);
    not n3 (out[3], or_out[3]);
    not n4 (out[4], or_out[4]);
    not n5 (out[5], or_out[5]);
    not n6 (out[6], or_out[6]);
    not n7 (out[7], or_out[7]);
    not n8 (out[8], or_out[8]);
    not n9 (out[9], or_out[9]);
    not n10 (out[10], or_out[10]);
    not n11 (out[11], or_out[11]);
    not n12 (out[12], or_out[12]);
    not n13 (out[13], or_out[13]);
    not n14 (out[14], or_out[14]);
    not n15 (out[15], or_out[15]);
    not n16 (out[16], or_out[16]);
    not n17 (out[17], or_out[17]);
    not n18 (out[18], or_out[18]);
    not n19 (out[19], or_out[19]);
    not n20 (out[20], or_out[20]);
    not n21 (out[21], or_out[21]);
    not n22 (out[22], or_out[22]);
    not n23 (out[23], or_out[23]);
    not n24 (out[24], or_out[24]);
    not n25 (out[25], or_out[25]);
    not n26 (out[26], or_out[26]);
    not n27 (out[27], or_out[27]);
    not n28 (out[28], or_out[28]);
    not n29 (out[29], or_out[29]);
    not n30 (out[30], or_out[30]);
    not n31 (out[31], or_out[31]);

endmodule
