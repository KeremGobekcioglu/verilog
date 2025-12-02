// or_32bit.v - Structural implementation
module or_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] y
);
    // Use gate primitives for each bit
    or (y[0],  a[0],  b[0]);
    or (y[1],  a[1],  b[1]);
    or (y[2],  a[2],  b[2]);
    or (y[3],  a[3],  b[3]);
    or (y[4],  a[4],  b[4]);
    or (y[5],  a[5],  b[5]);
    or (y[6],  a[6],  b[6]);
    or (y[7],  a[7],  b[7]);
    or (y[8],  a[8],  b[8]);
    or (y[9],  a[9],  b[9]);
    or (y[10], a[10], b[10]);
    or (y[11], a[11], b[11]);
    or (y[12], a[12], b[12]);
    or (y[13], a[13], b[13]);
    or (y[14], a[14], b[14]);
    or (y[15], a[15], b[15]);
    or (y[16], a[16], b[16]);
    or (y[17], a[17], b[17]);
    or (y[18], a[18], b[18]);
    or (y[19], a[19], b[19]);
    or (y[20], a[20], b[20]);
    or (y[21], a[21], b[21]);
    or (y[22], a[22], b[22]);
    or (y[23], a[23], b[23]);
    or (y[24], a[24], b[24]);
    or (y[25], a[25], b[25]);
    or (y[26], a[26], b[26]);
    or (y[27], a[27], b[27]);
    or (y[28], a[28], b[28]);
    or (y[29], a[29], b[29]);
    or (y[30], a[30], b[30]);
    or (y[31], a[31], b[31]);

endmodule