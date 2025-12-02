// register_file.v
module register_file(
    input  wire        clk,
    input  wire        reset,
    input  wire        reg_write,     // Write enable
    input  wire [4:0]  read_reg1,     // rs
    input  wire [4:0]  read_reg2,     // rt
    input  wire [4:0]  write_reg,     // rd (R-type) or rt (I-type)
    input  wire [31:0] write_data,
    output wire [31:0] read_data1,
    output wire [31:0] read_data2
);

    // 32 general purpose registers
    reg [31:0] regs [31:0];
    integer i;

    // Synchronous write + reset
    always @(posedge clk) begin
        if (reset) begin
            // clear all registers
            for (i = 0; i < 32; i = i + 1) begin
                regs[i] <= 32'b0;
            end
        end else begin
            if (reg_write && (write_reg != 5'd0)) begin
                regs[write_reg] <= write_data;
            end
            // $0 her zaman 0
            regs[0] <= 32'b0;
        end
    end

    // Asenkron okumalar
    assign read_data1 = regs[read_reg1];
    assign read_data2 = regs[read_reg2];

endmodule
