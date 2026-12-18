`timescale 1ns / 1ps

module signex_28_to_32(output [31:0] out, input [27:0] in);
    wire sign_bit;

    // Lower 28 bits connected directly using buffers
    buf (out[0], in[0]);
    buf (out[1], in[1]);
    buf (out[2], in[2]);
    buf (out[3], in[3]);
    buf (out[4], in[4]);
    buf (out[5], in[5]);
    buf (out[6], in[6]);
    buf (out[7], in[7]);
    buf (out[8], in[8]);
    buf (out[9], in[9]);
    buf (out[10], in[10]);
    buf (out[11], in[11]);
    buf (out[12], in[12]);
    buf (out[13], in[13]);
    buf (out[14], in[14]);
    buf (out[15], in[15]);
    buf (out[16], in[16]);
    buf (out[17], in[17]);
    buf (out[18], in[18]);
    buf (out[19], in[19]);
    buf (out[20], in[20]);
    buf (out[21], in[21]);
    buf (out[22], in[22]);
    buf (out[23], in[23]);
    buf (out[24], in[24]);
    buf (out[25], in[25]);
    buf (out[26], in[26]);
    buf (out[27], in[27]);

    // Sign bit extension to upper 4 bits
    buf (sign_bit, in[27]);
    buf (out[28], sign_bit);
    buf (out[29], sign_bit);
    buf (out[30], sign_bit);
    buf (out[31], sign_bit);
endmodule


