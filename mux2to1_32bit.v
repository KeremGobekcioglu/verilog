// mux2to1_32bit.v
module mux2to1_32bit(
    input  wire [31:0] input0,   // register data
    input  wire [31:0] input1,   // immediate
    input  wire        select,   // ALUSrc
    output wire [31:0] out
);
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : gen_mux
            mux2to1_1bit m (
                .in0 (input0[i]),
                .in1 (input1[i]),
                .sel (select),
                .out (out[i])
            );
        end
    endgenerate
endmodule
