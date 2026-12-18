`timescale 1ns / 1ps

module XOR_gate(
    input [31:0] A, B,
    output [31:0] out
    );
    
    // Declare 32 individual XOR gates
    xor x0 (out[0], A[0], B[0]);
    xor x1 (out[1], A[1], B[1]);
    xor x2 (out[2], A[2], B[2]);
    xor x3 (out[3], A[3], B[3]);
    xor x4 (out[4], A[4], B[4]);
    xor x5 (out[5], A[5], B[5]);
    xor x6 (out[6], A[6], B[6]);
    xor x7 (out[7], A[7], B[7]);
    xor x8 (out[8], A[8], B[8]);
    xor x9 (out[9], A[9], B[9]);
    xor x10 (out[10], A[10], B[10]);
    xor x11 (out[11], A[11], B[11]);
    xor x12 (out[12], A[12], B[12]);
    xor x13 (out[13], A[13], B[13]);
    xor x14 (out[14], A[14], B[14]);
    xor x15 (out[15], A[15], B[15]);
    xor x16 (out[16], A[16], B[16]);
    xor x17 (out[17], A[17], B[17]);
    xor x18 (out[18], A[18], B[18]);
    xor x19 (out[19], A[19], B[19]);
    xor x20 (out[20], A[20], B[20]);
    xor x21 (out[21], A[21], B[21]);
    xor x22 (out[22], A[22], B[22]);
    xor x23 (out[23], A[23], B[23]);
    xor x24 (out[24], A[24], B[24]);
    xor x25 (out[25], A[25], B[25]);
    xor x26 (out[26], A[26], B[26]);
    xor x27 (out[27], A[27], B[27]);
    xor x28 (out[28], A[28], B[28]);
    xor x29 (out[29], A[29], B[29]);
    xor x30 (out[30], A[30], B[30]);
    xor x31 (out[31], A[31], B[31]);

endmodule
