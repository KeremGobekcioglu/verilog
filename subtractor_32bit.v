// subtractor_32bit.v - Structural implementation
// a - b = a + (~b + 1) using two's complement
module subtractor_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] difference,
    output wire        borrow_out
);
    wire [31:0] b_inv;
    wire [31:0] b_twos_comp;
    wire        carry_temp;

    // Invert b using NOT gates structurally
    not_32bit inverter(
        .a(b),
        .y(b_inv)
    );

    // Add 1 to get two's complement (~b + 1)
    adder_32bit add1(
        .a        (b_inv),
        .b        (32'b00000000000000000000000000000001),
        .sum      (b_twos_comp),
        .carry_out(carry_temp)
    );

    // Add a + (~b + 1)
    adder_32bit add2(
        .a        (a),
        .b        (b_twos_comp),
        .sum      (difference),
        .carry_out(borrow_out)
    );

endmodule


module substract32(
    input wire [31:0] a,
    input wire [31:0] b,
    output wire [31:0] diff,
    output wire borrow
);

assign {borrow_out, difference} = a - b;

endmodule