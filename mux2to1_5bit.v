// mux2to1_5bit.v
module mux2to1_5bit(
    input  wire [4:0] input0,  // rt (I-type)
    input  wire [4:0] input1,  // rd (R-type)
    input  wire       select,  // RegDst
    output wire [4:0] out
);
    // Vector 2:1 mux
    assign out = select ? input1 : input0;
endmodule