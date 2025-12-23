// adder_32bit.v
// Combinational 32-bit adder using dataflow `assign`
module adder_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] sum,
    output wire        carry_out
);
    // Capture full 33-bit result: carry_out is the MSB (carry from bit 31)
    assign {carry_out, sum} = a + b;
endmodule

module add32 (
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] y
);
    assign y = a + b;
endmodule