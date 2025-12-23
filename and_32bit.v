// and_32bit.v - Combinational implementation using assign
module and_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] y
);
    // Bitwise AND across the full 32-bit vector
    assign y = a & b;
endmodule