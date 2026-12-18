/*
    Semester - 5
    Grp 36
    Lubesh Kumar Sharma 22CS30065
    Gopal JI 22CS10026
*/

module CPU_for_fpga(
    output reg [15:0] out,         // Output (lower or higher 16 bits of written_data)
    input clk,                     // Input clock (fast clock)
    input Interrupt,               // Interrupt signal
    input rst                      // Reset signal
);

    wire slowclk;                  // Slower clock
    wire [31:0] written_data;      // 32-bit written data from CPU
    wire [5:0] state;              // CPU state
    reg toggle;                    // Toggle to alternate between lower and upper 16 bits

    // Instance of the clock slower
    clock_slower s1 (
        .clk(clk),
        .rst(rst),
        .slowclk(slowclk)
    );

    // Instance of the CPU
    CPU cpu (
        .written_data(written_data),
        .state(state),
        .Interrupt(Interrupt),
        .clk(slowclk),
        .reset(rst)
    );

    // Output the lower or upper 16 bits of written_data alternately
    always @(posedge slowclk or posedge rst) begin
        if (rst) begin
            toggle <= 0;  // Reset toggle
            out <= 16'b0;  // Clear output on reset
        end else begin
            if (toggle == 0) begin
                out <= written_data[15:0];  // Lower 16 bits
            end else begin
                out <= written_data[31:16];  // Higher 16 bits
            end
            toggle <= ~toggle;  // Toggle between 0 and 1
        end
    end
endmodule
