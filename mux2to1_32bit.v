// mux2to1_32bit.v
module mux2to1_32bit(
    input  wire [31:0] input0,   // register data
    input  wire [31:0] input1,   // immediate
    input  wire        select,   // ALUSrc
    output wire [31:0] out
);
    // Dataflow / assign-based 2:1 mux
    assign out = (select) ? input1 : input0;
endmodule

module mux32(
    input wire [31:0] in0,
    input wire [31:0] in1,
    input wire sel,
    output wire [31:0] out
):

    genvar i;
    generate
        for(i = 0; i<32; i=i+1) begin: gen_multiplexer
            mux2to1 m(
                .a (in0[i]),
                .b (in1[i]),
                .sel (sel),
                .out( out[i])
            );
        end
    endgenerate

endmodule