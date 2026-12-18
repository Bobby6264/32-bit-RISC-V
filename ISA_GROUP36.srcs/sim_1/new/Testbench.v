`timescale 1ns/1ps

module test();
    reg Interrupt, clk;
    wire [31:0] written_data;
    wire [5:0] state;
    reg reset;
    CPU T(written_data,state, Interrupt, clk,reset);
    always begin
        #1 clk = ~clk;
    end
    initial begin
        $dumpfile("test.vcd");
        $dumpvars(0, test);
        clk = 0;
        Interrupt = 0; 
        reset = 1;
        #20 reset = 0;
        $monitor("Time: %0t | Data saved in regbank = %b",$time, written_data);
        #1000 Interrupt = 1;    // HALT instruction needs Interrupt = 1  
        #10 Interrupt = 0;        // After some time, another HALT is called but Interrupt = 0 so the program will stay halted
        $finish;
    end
endmodule