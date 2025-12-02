// mux2to1_1bit.v
module mux2to1_1bit(
    input  wire in0,
    input  wire in1,
    input  wire sel,
    output wire out
);
    wire nsel, w0, w1;

    not (nsel, sel);
    and (w0, in0, nsel);
    and (w1, in1, sel);
    or  (out, w0, w1);
endmodule
