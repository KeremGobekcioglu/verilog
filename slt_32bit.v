// slt_32bit.v - Signed comparison (a < b) using dataflow
// Returns 32'd1 if a < b (signed), else 32'd0
module slt_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] y
);
    // Use Verilog's signed comparison on 32-bit vectors
    wire lt_signed;
    assign lt_signed = ($signed(a) < $signed(b));
    assign y        = lt_signed ? 32'd1 : 32'd0;
endmodule