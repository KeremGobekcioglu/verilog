// mux6to1_32bit.v - 6-input 32-bit multiplexer for ALU
// select: 4-bit control (we only use specific patterns)
module mux6to1_32bit(
    input  wire [31:0] in0,    // AND result
    input  wire [31:0] in1,    // OR result
    input  wire [31:0] in2,    // ADD result
    input  wire [31:0] in3,    // XOR result
    input  wire [31:0] in4,    // SUB result
    input  wire [31:0] in5,    // SLT result
    input  wire [3:0]  select, // ALU control
    output wire [31:0] out
);
    // Dataflow 6:1 mux using chained ternaries
    assign out =
        (select == 4'b0000) ? in0 :  // AND
        (select == 4'b0001) ? in1 :  // OR
        (select == 4'b0010) ? in2 :  // ADD
        (select == 4'b0011) ? in3 :  // XOR
        (select == 4'b0110) ? in4 :  // SUB
        (select == 4'b0111) ? in5 :  // SLT
        32'b0;                       // default (unused codes)
endmodule