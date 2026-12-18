`timescale 1ns / 1ps

module signex_18_to_32(output [31:0] out, input [17:0] in);
    wire sign_bit;

    // Connect lower 18 bits directly to the output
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

    // Sign extension for the upper 14 bits
    buf (sign_bit, in[17]);
    buf (out[18], sign_bit);
    buf (out[19], sign_bit);
    buf (out[20], sign_bit);
    buf (out[21], sign_bit);
    buf (out[22], sign_bit);
    buf (out[23], sign_bit);
    buf (out[24], sign_bit);
    buf (out[25], sign_bit);
    buf (out[26], sign_bit);
    buf (out[27], sign_bit);
    buf (out[28], sign_bit);
    buf (out[29], sign_bit);
    buf (out[30], sign_bit);
    buf (out[31], sign_bit);
endmodule
