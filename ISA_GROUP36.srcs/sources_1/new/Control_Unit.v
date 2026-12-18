`timescale 1ns / 1ps

module control_unit(
    // output reg [5:0] state,
    output PCSel,
    output PCIn,
    output InstrRead,
    output Read1Sel,
    output [1:0] Read2Sel,
    output [1:0] WriteRegSel,
    output MemToReg,
    output RegRead,
    output RegWrite,
    output ImmSel,
    output AluSel,
    output [4:0] ALUOp,
    output [2:0] BrOp,
    output DataSel,
    output MemRead,
    output MemWrite,
    output reg [5:0]state,
    // output HaltCtrl,

    input Interrupt,
    input [3:0] opcode,
    input [4:0] func,
    input clk,
    input rst );

//    reg [5:0] state;
    reg [23:0] combine; // To assign all control signals (total span is 24 bits) at once
    assign {PCSel, PCIn, InstrRead, Read1Sel, Read2Sel, WriteRegSel, MemToReg, RegRead, RegWrite, ImmSel, AluSel, ALUOp, BrOp, DataSel, MemRead, MemWrite} = combine;

    always @(posedge clk) begin
         if(rst) begin
         state <= 6'b000000;
         combine <= 24'b111000000000000000000000;
         $display("Reset case");
         end
         else
         begin
        case(opcode)
            4'b0000:begin
                case (func)
                    5'b00000:begin // ADD
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000000000000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000001000100000000000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000000000000000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000100010000000000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000000000000000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from ADD");
                           end
                        endcase
                    end
                    5'b00001:begin // Sub
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000000001000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000001000100000001000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000000000001000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000100010000001000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000000000001000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from SUB");
                           end
                        endcase
                    end
                    5'b00010:begin // AND
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000000010000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000001000100000010000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000000000010000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000100010000010000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000000000010000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from AND");
                           end
                        endcase
                    end
                    5'b00011:begin //OR
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000000011000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000001000100000011000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000000000011000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000100010000011000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000000000011000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from OR");
                           end
                        endcase
                    end
                    5'b00100:begin //XOR
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000000100000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000001000100000100000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000000000100000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000100010000100000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000000000100000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from XOR");
                           end
                        endcase
                    end
                    5'b00101:begin //Sll
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000000101000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000001000100000101000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000000000101000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000100010000101000000;
                            end
                           6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000000000101000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from SLL");
                           end
                        endcase
                    end
                    5'b00110:begin //Sra
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000000110000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000001000100000110000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000000000110000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000100010000110000000;
                            end
                           6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000000000110000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from SRA");
                           end
                        endcase
                    end
                    5'b00111:begin //Srl
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000000111000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000001000100000111000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000000000111000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000100010000111000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000000000111000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from SRL");
                           end
                        endcase
                    end
                    5'b01000:begin //NOT
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000001000000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000001000100001000000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000000001000000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000100010001000000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000000001000000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from NOT");
                           end
                        endcase
                    end
                    5'b01001:begin //NOR
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000001001000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000001000100001001000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000000001001000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000100010001001000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000000001001000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from NOR");
                           end
                        endcase
                    end
                    5'b01010:begin //SLT
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000001010000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000001000100001010000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000000001010000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000100010001010000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000000001010000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from SLT");
                           end
                        endcase
                    end
                    5'b01011:begin //SGT
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000001011000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000001000100001011000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000000001011000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000100010001011000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000000001011000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from SGT");
                           end
                        endcase
                        end
                    5'b01100:begin // HAM
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000001100000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000001000100001100000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000000001100000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000100010001100000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000000001100000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from HAM");
                           end
                        endcase
                    end
        default:begin
            state <= 6'b000000;
            combine <= 24'b111000000000000000000000;
                        $display("Default case from R-type");
                    end
                endcase
            end

        4'b0011:begin // IMMEDIATES
                case (func)
                    5'b00000:begin // ADDI
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000000000000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000000000100000000000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000001100000000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000000011100000000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000001100000000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from ADDI");
                           end
                        endcase
                    end
                    5'b00001:begin // SubI
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000000001000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000000000100000001000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000001100001000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000000011100001000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000001100001000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from SUBI");
                           end
                        endcase
                    end
                    5'b00010:begin // ANDI
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000000010000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000000000100000010000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000001100010000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000000011100010000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000001100010000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from ANDI");
                           end
                        endcase
                    end
                    5'b00011:begin //ORI
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000000011000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000000000100000011000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000001100011000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000000011100011000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000001100011000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from ORI");
                           end
                        endcase
                    end
                    5'b00100:begin //XORI
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000000100000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000000000100000100000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000001100100000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000000011100100000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000001100100000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from XORI");
                           end
                        endcase
                    end
                    5'b00101:begin //SLI
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000000101000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000000000100000101000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000001100101000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000000011100101000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000001100101000000;
                            end
                            default:begin
                                state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                                $display("Default case from SLI");
                           end
                        endcase
                    end
                    5'b00110:begin //SRAI
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000000110000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000000000100000110000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000001100110000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000000011100110000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000001100110000000;
                            end
                           default:begin
                               state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                               $display("Default case from SRAI");
                           end
                        endcase
                    end
                    5'b00111:begin //SRLI
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000000111000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000000000100000111000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000001100111000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000000011100111000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000001100111000000;
                            end
                           default:begin
                               state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                               $display("Default case from SRLI");
                           end
                        endcase
                    end
                    5'b01010:begin //SLTI
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000001010000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000000000100001010000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000001101010000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000000011101010000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000001101010000000;
                            end
                           default:begin
                               state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                               $display("Default case from SLTI");
                           end
                        endcase
                    end
                    5'b01011:begin //SGTI
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000001011000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000000000100001011000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000001101011000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000000011101011000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000001101011000000;
                            end
                           default:begin
                               state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                               $display("Default case from SGTI");
                           end
                        endcase
                    end
                    5'b01111:begin //LUI
                        case (state)
                            6'b000000:begin
                                state <= 6'b000001;
                                combine <= 24'b001000000000001111000000;
                            end
                            6'b000001:begin
                                state <= 6'b000010;
                                combine <= 24'b000000000100001111000000;
                            end
                            6'b000010:begin
                                state <= 6'b000011;
                                combine <= 24'b000000000001101111000000;
                            end
                            6'b000011:begin
                                state <= 6'b000100;
                                combine <= 24'b000000000011101111000000;
                            end
                            6'b000100:begin
                                state <= 6'b000000;
                                combine <= 24'b010000000001101111000000;
                            end
                           default:begin
                               state <= 6'b000000;
                                combine <= 24'b111000000000000000000000;
                               $display("Default case from LUI");
                           end
                        endcase
                    end
        default:begin
            state <= 6'b000000;
            combine <= 24'b111000000000000000000000;
                        $display("Default case from I-type");
                    end
                endcase
        end

        4'b0001:begin //LD
                case (state)
                    6'b000000:begin
                        state <= 6'b000001;
                        combine <= 24'b001000000000011111000000;
                    end
                    6'b000001:begin
                        state <= 6'b000010;
                        combine <= 24'b000000000100011111000000;
                    end
                    6'b000010:begin
                        state <= 6'b000011;
                        combine <= 24'b000000000001100000000000;
                    end
                    6'b000011:begin
                        state <= 6'b000100;
                        combine <= 24'b000000000001111111000010;
                    end
                    6'b000100:begin
                        state <= 6'b000101;
                        combine <= 24'b000000011011111111000000;
                    end
                    6'b000101:begin
                        state <= 6'b000000;
                        combine <= 24'b010000000001111111000000;
                    end
        default:begin
            state <= 6'b000000;
            combine <= 24'b111000000000000000000000;
                        $display("Default case from LD");
                    end
                endcase
        end

        4'b0010:begin //ST
                case (state)
                    6'b000000:begin
                        state <= 6'b000001;
                        combine <= 24'b001000000000011111000000;
                    end
                    6'b000001:begin
                        state <= 6'b000010;
                        combine <= 24'b000000000100011111000000;
                    end
                    6'b000010:begin
                        state <= 6'b000011;
                        combine <= 24'b000000000001100000000000;
                    end
                    6'b000011:begin
                        state <= 6'b000100;
                        combine <= 24'b000010000101111111000000;
                    end
                    6'b000100:begin
                        state <= 6'b000101;
                        combine <= 24'b000000000001111111000001;
                    end
                    6'b000101:begin
                        state <= 6'b000000;
                        combine <= 24'b010000000000011111000000;
                    end
        default:begin
            state <= 6'b000000;
            combine <= 24'b111000000000000000000000;
                        $display("Default case from ST");
                    end
                endcase
            end

        4'b0101:begin //BR
                case (state)
                    6'b000000:begin
                        state <= 6'b000001;
                        combine <= 24'b001000000000000000000000;
                    end
                    6'b000001:begin
                        state <= 6'b000000;
                        combine <= 24'b010000000000000000001000;
                    end
        default:begin
            state <= 6'b000000;
            combine <= 24'b111000000000000000000000;
                        $display("Default case from BR");
                    end
                endcase
            end

        4'b0110:begin//BMI
                case (state)
                    6'b000000:begin
                        state <= 6'b000001;
                        combine <= 24'b001000000000000000000000;
                    end
                    6'b000001:begin
                        state <= 6'b000010;
                        combine <= 24'b000000000100000000000000;
                    end
                    6'b000010:begin
                        state <= 6'b000011;
                        combine <= 24'b000000000000000000000000;
                    end
                    6'b000011:begin
                        state <= 6'b000000;
                        combine <= 24'b010000000001000000010000;
                    end
        default:begin
            state <= 6'b000000;
            combine <= 24'b111000000000000000000000;
                        $display("Default case from BMI");
                    end
                endcase
            end
        
        4'b0111:begin//BPL
            case (state)
                    6'b000000:begin
                        state <= 6'b000001;
                        combine <= 24'b001000000000000000000000;
                    end
                    6'b000001:begin
                        state <= 6'b000010;
                        combine <= 24'b000000000100000000000000;
                    end
                    6'b000010:begin
                        state <= 6'b000011;
                        combine <= 24'b000000000000000000000000;
                    end
                    6'b000011:begin
                        state <= 6'b000000;
                        combine <= 24'b010000000001000000011000;
                    end
        default:begin
            state <= 6'b000000;
            combine <= 24'b111000000000000000000000;
                        $display("Default case from BPL");
                    end
                endcase
         end
        
        4'b1000:begin//BZ
                case (state)
                    6'b000000:begin
                        state <= 6'b000001;
                        combine <= 24'b001000000000000000000000;
                    end
                    6'b000001:begin
                        state <= 6'b000010;
                        combine <= 24'b000000000100000000000000;
                    end
                    6'b000010:begin
                        state <= 6'b000011;
                        combine <= 24'b000000000000000000000000;
                    end
                    6'b000011:begin
                        state <= 6'b000000;
                        combine <= 24'b010000000001000000100000;
                    end
        default:begin
            state <= 6'b000000;
            combine <= 24'b111000000000000000000000;
                        $display("Default case from BZ");
                    end
                endcase
            end
        
        4'b1101:begin //MOVE
                case (state)
                    6'b000000:begin
                        state <= 6'b000001;
                        combine <= 24'b001000000000000000000000;
                    end
                    6'b000001:begin
                        state <= 6'b000010;
                        combine <= 24'b000000000100000000000000;
                    end
                    6'b000010:begin
                        state <= 6'b000011;
                        combine <= 24'b000000000000000000000000;
                    end
                    6'b000011:begin
                        state <= 6'b000000;
                        combine <= 24'b010000100010000000000000;
                    end
        default:begin
            state <= 6'b000000;
            combine <= 24'b111000000000000000000000;
                        $display("Default case from MOVE");
                    end
                endcase
            end

        4'b1100:begin// CMOV
                case (state)
                    6'b000000:begin
                        state <= 6'b000001;
                        combine <= 24'b001000000000000000000000;
                    end
                    6'b000001:begin
                        state <= 6'b000010;
                        combine <= 24'b000001000100000000000000;
                    end
                    6'b000010:begin
                        state <= 6'b000011;
                        combine <= 24'b000000000000011110000000;
                    end
                    6'b000011:begin
                        state <= 6'b000000;
                        combine <= 24'b010000100010011110000000;
                    end
        default:begin
            state <= 6'b000000;
            combine <= 24'b111000000000000000000000;
                        $display("Default case from CMOV");
                    end
                endcase
            end

        4'b1110:begin //HALT
                case (state)
                    6'b000000:begin
                        state <= 6'b000001;
                        combine <= 24'b001000000000000000000000;
                    end
                    6'b000001:begin
                        if(Interrupt)
                        begin
                            state <= 6'b000000;
                            combine <= 24'b010000000000000000000000;
                        end
                        else
                        begin
                            state <= 6'b000001;
                            combine <= 24'b001000000000000000000000;
                            $display("Waiting for the Interrupt to come");
                        end
                    end
        default:begin
            state <= 6'b000000;
            combine <= 24'b111000000000000000000000;
                        $display("Default case from HALT");
                    end
                endcase
            end

        4'b1111:begin //NOP
                case (state)
                    6'b000000:begin
                        state <= 6'b000001;
                        combine <= 24'b001000000000000000000000;
                    end
                    6'b000001:begin
                        state <= 6'b000000;
                        combine <= 24'b010000000000000000000000;
                    end
                   default:begin
                        state <= 6'b000000;
                        combine <= 24'b111000000000000000000000;
                       $display("Default case from NOP");
                   end
                endcase
            end

        default:begin
            state <= 6'b000000;
            // combine <= 24'b111000000000000000000000;
            $display("Invalid opcode");
        end
    endcase
    end
     end

endmodule