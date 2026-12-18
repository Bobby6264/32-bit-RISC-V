`timescale 1ns / 1ps

module pc(output reg [31:0] out, input [31:0] in, input pc_in, input clk,input rst);
    always @(posedge clk) begin
        if(rst) out<=32'd0;
        else if (pc_in) out <= in;
        else out<=out;
    end
endmodule