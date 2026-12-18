`timescale 1ns / 1ps

module Data_Memory(
    input wire clk,
    input wire [31:0] Address,
    input wire MemRead,
    input wire MemWrite,
    input wire [31:0] Data_in,
    output reg [31:0] Data_out,
    input rst
    );
reg [31:0] memory[50:0];

always @(posedge clk) 
    begin
    if(rst)
    begin
        memory[0]<=32'd0;
        memory[1]<=32'd1;
        memory[2]<=32'd2;
        memory[3]<=32'd3;
        memory[4]<=32'd4;
        memory[5]<=32'd5;
        memory[6]<=32'd6;
        memory[7]<=32'd7;
        memory[8]<=32'd8;
        memory[9]<=32'd9;
        memory[10]<=32'd10;
        memory[11]<=32'd15;
        memory[12]<=32'd95;
        memory[13]<=32'd25;
        memory[14]<=32'd14;
        memory[15]<=32'd35;
        memory[16]<=32'd16;
        memory[17]<=32'd40;
        memory[18]<=32'd0;
        memory[19]<=32'd50;
        memory[20]<=32'd17;
        Data_out <= 0;
    end
    if(MemRead)
    begin
        Data_out <= memory[Address];
        $display("Time: %0t | Memory is Read %b",$time,memory[Address]);
    end
    else if(MemWrite)
    begin
         Data_out <= Data_out;
        memory[Address] <= Data_in;
        $display("Time: %0t | Memory is Written %b",$time,Data_in);
    end
    else begin
        Data_out <= 0;
    end
    // $display("DATA_OUT = %h , read_Enable = %b write_enable = %b,Address main memory - %b",Data_out,MemRead,MemWrite,Address);  
end

endmodule
