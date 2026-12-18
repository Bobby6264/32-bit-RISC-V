`timescale 1ns / 1ps

module ALU(
    input [31:0] A,
    input [31:0] B,
    input [4:0] ALUop,
    input rst,  // Reset input
    output reg [31:0] result,
    output reg zero,
    output reg sign,
    output reg over
);
    wire carry_out1, carry_out2;
    wire [31:0] add_result, sub_result, and_result, or_result, xor_result, nor_result;
    wire [31:0] not_result, shift_left_logical, shift_right_logical, increment_A_by4;
    wire [31:0] decrement_A_by4, shift_right_arithmetic, slt_result, sgt_result, lui_result;
    wire [31:0] ham_result, selected_result, Cmov_output;

    // Operations
    Adder_32bit add32(.a(A), .b(B), .cin(1'b0), .sum(add_result), .cout(carry_out1));
    Subtract_32bit subtract32(.a(A), .b(B), .sub(sub_result));
    And_32bit and32(.A(A), .B(B), .out(and_result));
    Or_32_bit or32(.A(A), .B(B), .out(or_result));
    XOR_gate xor32(.A(A), .B(B), .out(xor_result));
    Nor_32_bit nor32(.A(A), .B(B), .out(nor_result));
    Not_32_bit not32(.A(A), .out(not_result));
    Shift_left_32bit sll32(.A(A), .B(B), .shifted_result(shift_left_logical));
    Shift_right_32bit srl32(.A(A), .B(B), .shifted_result(shift_right_logical));
    Shift_right_arithmetic_32bit sra32(.A(A), .B(B[0]), .shifted_result(shift_right_arithmetic));
    Increment_by4_32bit incre32(.in(A), .out(increment_A_by4), .carry_out(carry_out2));
    Decrement_by4_32bit decre32(.in(A), .out(decrement_A_by4));
    SLT_32bit slt32(.A(A), .B(B), .result(slt_result));
    SGT_32bit sgt32(.A(A), .B(B), .result(sgt_result));
    LUI_32bit lui32(.B(B), .result(lui_result));
    Hamming_Weight hw32(.A(A), .count(ham_result));
    CMOV cmov1(.A(A), .B(B), .result(Cmov_output));

    // 16-to-1 MUX to select the operation result
    mux_16to1_32 mux_select(
        .in0(add_result), .in1(sub_result), .in2(and_result), .in3(or_result),
        .in4(xor_result), .in5(shift_left_logical), .in6(shift_right_arithmetic),
        .in7(shift_right_logical), .in8(not_result), .in9(nor_result),
        .in10(slt_result), .in11(sgt_result), .in12(ham_result),
        .in13(decrement_A_by4), .in14(increment_A_by4), .in15(lui_result),
        .sel(ALUop[3:0]), .out(selected_result)
    );

    always @(*) begin
        if (rst) begin
            // Reset all outputs to 0 when rst is active
            result = 32'b0;
            zero = 0;
            sign = 0;
            over = 0;
        end else begin
            case (ALUop)
                5'b11111: result <= result;  // No change in result
                5'b11110: result <= Cmov_output;
                default:  result <= selected_result;
            endcase
            zero = (result == 0);
            sign = result[31];
            if (ALUop == 5'b00000 || ALUop == 5'b00001) begin
                over = ((A[31] & (B[31] ^ (ALUop == 5'b00001))) ^ result[31]);
            end else begin
                over = 0;
            end
        end
    end
endmodule
