`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.10.2024 16:12:55
// Design Name: 
// Module Name: Top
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


module CPU(
    output [31:0] written_data,
    output [5:0] state,
    input Interrupt,
    input clk,
    input reset);
    
    // FROM CU
    wire PCSel;
    wire PCIn;
    wire InstrRead;
    wire Read1Sel;
    wire [1:0] Read2Sel;
    wire [1:0] WriteRegSel;
    wire MemToReg;
    wire RegRead;
    wire RegWrite;
    wire ImmSel;
    wire AluSel;
    wire [4:0] ALUOp;
    wire [2:0] BrOp;
    wire DataSel;
    wire MemRead;
    wire MemWrite;

    // FROM DP
    wire [3:0] opcode;
    wire [4:0] func;
    wire zero;
    wire sign;
    wire overflow;

    wire brsignal;

    control_unit cu(
        .state(state),
        .PCSel(PCSel),
        .PCIn(PCIn),
        .InstrRead(InstrRead),
        .Read1Sel(Read1Sel),
        .Read2Sel(Read2Sel),
        .WriteRegSel(WriteRegSel),
        .MemToReg(MemToReg),
        .RegRead(RegRead),
        .RegWrite(RegWrite),
        .ImmSel(ImmSel),
        .AluSel(AluSel),
        .ALUOp(ALUOp),
        .DataSel(DataSel),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .BrOp(BrOp),
        .Interrupt(Interrupt),
        .opcode(opcode),
        .func(func),
        .clk(clk),
        .rst(reset)
    );

    Data_Path dp(
        .opcode(opcode),
        .func(func),
        .zero(zero),
        .sign(sign),
        .overflow(overflow),
        .written_data(written_data),
        .PCSel(PCSel),
        .PCIn(PCIn),
        .InstrRead(InstrRead),
        .Read1Sel(Read1Sel),
        .Read2Sel(Read2Sel),
        .WriteRegSel(WriteRegSel),
        .MemToReg(MemToReg),
        .RegRead(RegRead),
        .RegWrite(RegWrite),
        .ImmSel(ImmSel),
        .AluSel(AluSel),
        .ALUOp(ALUOp),
        .DataSel(DataSel),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .Branch_output(brsignal),
        .clk(clk),
        .rst(reset)
    );

    branch_control bc(
        .brsignal(brsignal),
        .BrOp(BrOp),
        .zero(zero),
        .sign(sign),
        .carry(overflow)
    );
endmodule