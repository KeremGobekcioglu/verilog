// adder_32bit.v
module adder_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] sum,
    output wire        carry_out
);
    wire [31:0] c; // carry chain

    // bit 0
    full_adder_1bit fa0(
        .a   (a[0]),
        .b   (b[0]),
        .cin (1'b0),
        .sum (sum[0]),
        .cout(c[0])
    );

    genvar i;
    generate
        for (i = 1; i < 32; i = i + 1) begin : gen_adder
            full_adder_1bit fai(
                .a   (a[i]),
                .b   (b[i]),
                .cin (c[i-1]),
                .sum (sum[i]),
                .cout(c[i])
            );
        end
    endgenerate

    assign carry_out = c[31];
endmodule
