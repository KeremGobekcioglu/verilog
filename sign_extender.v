// sign_extender.v - sign extension using assign
module sign_extender(
    input  wire [15:0] immediate_in,
    output wire [31:0] immediate_out
);
    // Replicate the sign bit across the upper 16 bits, pass through the lower 16 bits
    assign immediate_out = {{16{immediate_in[15]}}, immediate_in};
endmodule