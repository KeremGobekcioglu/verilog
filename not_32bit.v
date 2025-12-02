// not_32bit.v - Structural implementation
module not_32bit(
    input  wire [31:0] a,
    output wire [31:0] y
);
    // Use gate primitives for each bit
    not (y[0],  a[0]);
    not (y[1],  a[1]);
    not (y[2],  a[2]);
    not (y[3],  a[3]);
    not (y[4],  a[4]);
    not (y[5],  a[5]);
    not (y[6],  a[6]);
    not (y[7],  a[7]);
    not (y[8],  a[8]);
    not (y[9],  a[9]);
    not (y[10], a[10]);
    not (y[11], a[11]);
    not (y[12], a[12]);
    not (y[13], a[13]);
    not (y[14], a[14]);
    not (y[15], a[15]);
    not (y[16], a[16]);
    not (y[17], a[17]);
    not (y[18], a[18]);
    not (y[19], a[19]);
    not (y[20], a[20]);
    not (y[21], a[21]);
    not (y[22], a[22]);
    not (y[23], a[23]);
    not (y[24], a[24]);
    not (y[25], a[25]);
    not (y[26], a[26]);
    not (y[27], a[27]);
    not (y[28], a[28]);
    not (y[29], a[29]);
    not (y[30], a[30]);
    not (y[31], a[31]);

endmodule