// mux2to1_1bit.v
module mux2to1_1bit(
    input  wire in0,
    input  wire in1,
    input  wire sel,
    output wire out
);
    // Simple 1-bit 2:1 mux
    assign out = sel ? in1 : in0;
endmodule