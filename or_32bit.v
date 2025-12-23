// or_32bit.v - Combinational implementation using assign
module or_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] y
);
    // Bitwise OR across the full 32-bit vector
    assign y = a | b;
endmodule