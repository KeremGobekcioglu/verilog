// sign_extender.v - STRUCTURAL FIX
module sign_extender(
    input  wire [15:0] immediate_in,
    output wire [31:0] immediate_out
);

    wire sign_bit = immediate_in[15];
    
    // Lower 16 bits [15:0]: Direct connection (simple routing is allowed) [cite: 332]
    assign immediate_out[15:0] = immediate_in;

    // Upper 16 bits [31:16]: Structurally replicate sign_bit (immediate_in[15]) [cite: 331]
    
    // Explicitly connect each bit to the sign_bit
    // This maintains the structural intent of bit replication without high-level operators.
    assign immediate_out[16] = sign_bit;
    assign immediate_out[17] = sign_bit;
    assign immediate_out[18] = sign_bit;
    assign immediate_out[19] = sign_bit;
    assign immediate_out[20] = sign_bit;
    assign immediate_out[21] = sign_bit;
    assign immediate_out[22] = sign_bit;
    assign immediate_out[23] = sign_bit;
    assign immediate_out[24] = sign_bit;
    assign immediate_out[25] = sign_bit;
    assign immediate_out[26] = sign_bit;
    assign immediate_out[27] = sign_bit;
    assign immediate_out[28] = sign_bit;
    assign immediate_out[29] = sign_bit;
    assign immediate_out[30] = sign_bit;
    assign immediate_out[31] = sign_bit;

endmodule