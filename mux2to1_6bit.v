// mux2to1_6bit.v
module mux2to1_6bit(
    input  wire [5:0] input0,  // funct
    input  wire [5:0] input1,  // opcode (or other)
    input  wire       select,  // control
    output wire [5:0] out
);
    // Vector 2:1 mux
    assign out = select ? input1 : input0;
endmodule