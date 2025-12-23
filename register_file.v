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

module register(
input wire click,
input wire reset,
input wire reg_wrt,
input wire [4:0] rs,
input wire [4:0] rt,
input wire [4:0] rd_rt,
input wire [31:0] write_data,
output wire [31:0] read_data1,
output wire [31:0] read_data2
);

reg [31:0] regs [31:0];

integer i;
always @(posedge click) begin
    if(reset) begin
        for(i = 0; i<32; i=i+1) begin
        regs[i] <= 32'b0;
    end
    end
    else begin
        if(reg_wrt && (rd_rt != (5'd0))) begin
            regs[rd_rt] <= write_data;
    end
    regs[0] = 32'b0;
    end
end

assign read_data1 = regs[rs];
assign read_data2 = regs[rt];
endmodule