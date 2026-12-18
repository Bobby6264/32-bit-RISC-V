`timescale 1ns / 1ps

module Register_bank(
    input [4:0] Read_Register_1,
    input [4:0] Read_Register_2,
    input [4:0] Write_Register,
    input RegRead,
    input RegWrite,
    input clk,
    input rst,              // Reset signal
    input [31:0] Write_Data,
    output [31:0] regA,
    output [31:0] regB,
    output reg [31:0] written_data
);
    reg [31:0] register[31:0];  // 32 registers, each 32 bits wide
    reg [31:0] readp1, readp2;

    // Initialization and write operations
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all registers to 0 when rst is high
            register[0] <= 32'b0;
            register[1] <= 32'b1;
            register[2] <= 32'b10;
            register[3] <= 32'b11;
            register[4] <= 32'b100;
            register[5] <= 32'b101;
            register[6] <= 32'b110;
            register[7] <= 32'b111;
            register[8] <= 32'b1000;
            register[9] <= 32'b1001;
            register[10] <= 32'b1010;
            register[11] <= 32'b1011;
            register[12] <= 32'b1100;
            register[13] <= 32'b1101;
            register[14] <= 32'b1110;
            register[15] <= 32'b1111;
            register[16] <= 32'b10000;
            register[17] <= 32'b10001;
            register[18] <= 32'b10010;
            register[19] <= 32'b10011;
            register[20] <= 32'b10100;
            register[21] <= 32'b10101;
            register[22] <= 32'b10110;
            register[23] <= 32'b10111;
            register[24] <= 32'b11000;
            register[25] <= 32'b11001;
            register[26] <= 32'b11010;
            register[27] <= 32'b11011;
            register[28] <= 32'b11100;
            register[29] <= 32'b11101;
            register[30] <= 32'b11110;
            register[31] <= 32'b11111;
            written_data <= 32'b0;
  // Reset written_data as well
        end else if (RegWrite) begin
            // Write data to register when RegWrite is enabled
            register[Write_Register] <= Write_Data;
            written_data <= Write_Data;  // Capture written data
        end
        else
        begin
            written_data <= written_data;
        end
    end

    // Read operations (on positive clock edge)
    always @(negedge clk) begin
    if (rst)
        begin
        readp1 <= 32'd0;
        readp2<=32'd0;
        end
        else if (RegRead) begin
            // Perform reads for the registers
            readp1 <= register[Read_Register_1];
            readp2 <= register[Read_Register_2];
        end
        else
        begin
            readp1 <= readp1;
            readp2 <= readp2;
        end
    end

    // Assign outputs to read values
    assign regA = readp1;
    assign regB = readp2;

endmodule
