`timescale 1ns / 1ps

module Adder_1bit(a,b,c,sum,carry);
    input a,b,c;
	output sum,carry;
	wire t1,t2,t3,t4;
	
	xor g1(t1,a,b);
	xor g2(sum,t1,c);
	
	and g3(t2,a,b);
	or g4(t3,a,b);
	and g5(t4,c,t3);
	or g6(carry,t2,t4);
endmodule
