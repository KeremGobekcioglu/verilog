// Simple wrapper to match mips_cpu port naming
module reg_file (
    input  wire        clk,
    input  wire        rst,
    input  wire        we,
    input  wire [4:0]  ra1,
    input  wire [4:0]  ra2,
    input  wire [4:0]  wa,
    input  wire [31:0] wd,
    output wire [31:0] rd1,
    output wire [31:0] rd2
);
    register_file rf_impl (
        .clk(clk),
        .reset(rst),
        .reg_write(we),
        .read_reg1(ra1),
        .read_reg2(ra2),
        .write_reg(wa),
        .write_data(wd),
        .read_data1(rd1),
        .read_data2(rd2)
    );
endmodule