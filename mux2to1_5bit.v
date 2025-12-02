// mux2to1_5bit.v
module mux2to1_5bit(
    input  wire [4:0] input0,  // rt (I-type)
    input  wire [4:0] input1,  // rd (R-type)
    input  wire       select,  // RegDst
    output wire [4:0] out
);
    mux2to1_1bit m0(input0[0], input1[0], select, out[0]);
    mux2to1_1bit m1(input0[1], input1[1], select, out[1]);
    mux2to1_1bit m2(input0[2], input1[2], select, out[2]);
    mux2to1_1bit m3(input0[3], input1[3], select, out[3]);
    mux2to1_1bit m4(input0[4], input1[4], select, out[4]);
endmodule
