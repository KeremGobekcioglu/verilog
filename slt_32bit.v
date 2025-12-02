// slt_32bit.v - Structural signed comparison (a < b)
// Returns 32'd1 if a < b (signed), else 32'd0
module slt_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] y
);
    wire [31:0] diff;
    wire        borrow;
    
    // Compute a - b
    subtractor_32bit sub(
        .a         (a),
        .b         (b),
        .difference(diff),
        .borrow_out(borrow)
    );

    // For signed comparison:
    // If signs differ: a < b when a is negative (a[31] == 1)
    // If signs same: a < b when difference is negative (diff[31] == 1)
    
    wire signs_differ;
    wire signs_same;
    wire a_negative;
    wire diff_negative;
    wire lt_diff_signs;
    wire lt_same_signs;
    wire result_bit;
    
    // Check if signs differ
    xor (signs_differ, a[31], b[31]);
    not (signs_same, signs_differ);
    
    // a is negative
    and (a_negative, a[31], 1'b1);
    
    // diff is negative
    and (diff_negative, diff[31], 1'b1);
    
    // If signs differ, result = a[31]
    and (lt_diff_signs, signs_differ, a_negative);
    
    // If signs same, result = diff[31]
    and (lt_same_signs, signs_same, diff_negative);
    
    // Final result
    or (result_bit, lt_diff_signs, lt_same_signs);
    
    // Output: bit 0 = result, rest = 0
    assign y[0] = result_bit;
    assign y[1] = 1'b0;
    assign y[2] = 1'b0;
    assign y[3] = 1'b0;
    assign y[4] = 1'b0;
    assign y[5] = 1'b0;
    assign y[6] = 1'b0;
    assign y[7] = 1'b0;
    assign y[8] = 1'b0;
    assign y[9] = 1'b0;
    assign y[10] = 1'b0;
    assign y[11] = 1'b0;
    assign y[12] = 1'b0;
    assign y[13] = 1'b0;
    assign y[14] = 1'b0;
    assign y[15] = 1'b0;
    assign y[16] = 1'b0;
    assign y[17] = 1'b0;
    assign y[18] = 1'b0;
    assign y[19] = 1'b0;
    assign y[20] = 1'b0;
    assign y[21] = 1'b0;
    assign y[22] = 1'b0;
    assign y[23] = 1'b0;
    assign y[24] = 1'b0;
    assign y[25] = 1'b0;
    assign y[26] = 1'b0;
    assign y[27] = 1'b0;
    assign y[28] = 1'b0;
    assign y[29] = 1'b0;
    assign y[30] = 1'b0;
    assign y[31] = 1'b0;

endmodule