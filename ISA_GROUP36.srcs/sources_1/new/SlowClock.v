`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.11.2024 16:41:07
// Design Name: 
// Module Name: SlowClock
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module clock_slower(
    input clk,          // input clock
    input rst,          // reset
    output reg slowclk  // output slower clock
);

    reg [31:0] counter;  // 32-bit counter for clock division

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            counter <= 32'd0;   // Reset counter on reset signal
            slowclk <= 0;       // Reset slower clock
        end else begin
            if (counter == 32'd49999) begin 
                counter <= 32'd0;
                slowclk <= ~slowclk;  
            end else begin
                counter <= counter + 1;
            end
        end
    end
endmodule
