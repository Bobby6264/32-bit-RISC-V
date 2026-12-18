`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.10.2024 15:49:04
// Design Name: 
// Module Name: Data_Path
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


module Data_Path(
    output [3:0] opcode,
    output [4:0] func,

    output zero,
    output sign,
    output overflow,

    output [31:0] written_data,

    input PCSel,
    input PCIn,
    input InstrRead,
    input Read1Sel,
    input [1:0] Read2Sel,
    input [1:0] WriteRegSel,
    input MemToReg,
    input RegRead,
    input RegWrite,
    input ImmSel,
    input AluSel,
    input [4:0] ALUOp,
    input DataSel,
    input MemRead,
    input MemWrite,
    
    input Branch_output,
    
    input clk,
    input rst);


    // Wires to connect modules
    wire [31:0] Pc_Adder_Out;
    wire [31:0] Memory_Out;
    wire [31:0] Next_PC;
    wire [31:0] PCval;
    wire [31:0] Pc_MUX;
    wire [31:0] Immediate_Select_out;
    wire [4:0] Instr27_23; 
    wire [4:0] Instr22_18; 
    wire [4:0] Instr17_13; 
    wire [27:0] Instr27_0; 
    wire [17:0] Instr22_5;
    wire [31:0] Extend_28_32_output;
    wire [31:0] Extend_18_32_output;
    wire [4:0] Read_Register_2;
    wire [4:0] Read_Register_1;
    wire [4:0] Write_Register;
    wire [31:0] regA;
    wire [31:0] regB;
    wire [31:0] Write_Data;
    wire [31:0] Alu_out;
    wire [31:0] ALU_operand_2;
    wire [31:0] Data_of_Memory;
    wire [31:0] instruction_output;
    
    Mux_2to1_32bit MUX_PCSel(
        .result(Next_PC),
        .in1(Pc_Adder_Out),
        .in2(Memory_Out),
        .Select(PCSel)
    );

    pc_adder PCADDER(
        .out(Pc_Adder_Out),
        .in_0(Pc_MUX),
        .in_1(PCval)
    );

    pc PC(
        .out(PCval),
        .in(Next_PC),
        .pc_in(PCIn),
        .clk(clk),
        .rst(rst)
    );

    Mux_2to1_32bit MUX_BRSINGAL(
        .result(Pc_MUX),
        .in1(32'b00000000000000000000000000000001),
        .in2(Immediate_Select_out),
        .Select(Branch_output)
    );

    Instruction_Cache INSTRMEM( //for the testbench
        .Instr31_28(opcode),
        .Instr4_0(func),
        .Instr27_23(Instr27_23), 
        .Instr22_18(Instr22_18), 
        .Instr17_13(Instr17_13), 
        .Instr27_0(Instr27_0), 
        .Instr22_5(Instr22_5),
        .Address(PCval),
        .InstrRead(InstrRead),
        .rst(rst)
    );
    
//    Instruction_Cache_ROM( //for FPGA
//        .clka(clk),
//        .addra(PCval[9:0]),
//        .ena(InstrRead),
//        .douta(instruction_output));
        
//     assign opcode = instruction_output[31:28];
//     assign func = instruction_output[4:0];
//     assign Instr27_23 = instruction_output[27:23];
//     assign Instr22_18 = instruction_output[22:18];
//     assign Instr17_13 = instruction_output[17:13];
//     assign Instr27_0 = instruction_output[27:0];
//     assign Instr22_5 = instruction_output[22:5];

    signex_28_to_32 SIGNEX2832(
        .out(Extend_28_32_output),
        .in(Instr27_0)
    );

    signex_18_to_32 SIGNEX1832(
        .out(Extend_18_32_output),
        .in(Instr22_5)
    );

    Mux_3to1_5bit MUX_READ2SEL(
        .out(Read_Register_2),
        .in_0(5'b00000),
        .in_1(Instr22_18),
        .in_2(func),
        .contr(Read2Sel)
    );

    Mux_2to1_5bit MUX_READ1SEL(
        .out(Read_Register_1),
        .in_0(Instr27_23),
        .in_1(5'b10000),
        .contr(Read1Sel)
    );

    Mux_3to1_5bit MUX_WRITEREGSEL(
        .out(Write_Register),
        .in_0(Read_Register_1),
        .in_1(func),
        .in_2(Instr17_13),
        .contr(WriteRegSel)
    );

    Mux_2to1_32bit Immediate_sel_mux(
        .result(Immediate_Select_out),
        .in1(Extend_28_32_output),
        .in2(Extend_18_32_output),
        .Select(ImmSel)
    );

    Register_bank Register_bank(
        .regA(regA),
        .regB(regB),
        .written_data(written_data),
        .Read_Register_1(Read_Register_1),
        .Read_Register_2(Read_Register_2),
        .Write_Register(Write_Register),
        .Write_Data(Write_Data),
        .RegRead(RegRead),
        .RegWrite(RegWrite),
        .rst(rst),
        .clk(clk)
    );

    Mux_2to1_32bit MUX_WRITEINFOSEL (
        .result(Write_Data),
        .in1(Alu_out),
        .in2(Memory_Out),
        .Select(MemToReg)
    );

    Mux_2to1_32bit MUX_ALUIN2 (
        .result(ALU_operand_2),
        .in1(regB),
        .in2(Immediate_Select_out),
        .Select(AluSel)
    );

    ALU alu (
        .result(Alu_out),
        .zero(zero),
        .sign(sign),
        .over(overflow),
        .A(regA),
        .B(ALU_operand_2),
        .ALUop(ALUOp),
        .rst(rst)
    );

    Mux_2to1_32bit MUX_DATASEL (
        .result(Data_of_Memory),
        .in1(regB),
        .in2(Next_PC),
        .Select(DataSel)
    );

    Data_Memory DATAMEM (
        .Data_out(Memory_Out),
        .Address(Alu_out),
        .Data_in(Data_of_Memory),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .rst(rst),
        .clk(clk)
    );
//       Data_Memory_RAM D1(
//        .douta(Memory_Out),
//        .addra(Alu_out[9:0]),
//        .dina(Data_of_Memory),
//        .ena(MemRead|MemWrite),
//        .wea(MemWrite),
//        .clka(clk));
endmodule
