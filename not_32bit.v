// not_32bit.v - Combinational implementation using assign
module not_32bit(
    input  wire [31:0] a,
    output wire [31:0] y
);
    // Bitwise NOT across the full 32-bit vector
    assign y = ~a;
endmodule