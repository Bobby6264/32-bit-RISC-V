`timescale 1ns / 1ps

module Mux_2to1_32bit(
    output reg [31:0] result,
    input wire [31:0] in1,
    input wire [31:0] in2,
    input wire Select
    );

    always @(*) begin
        result = (Select) ? in2 : in1;  // Select input based on Select signal
    end

endmodule
