module pc_reg (
    input  wire        clk,
    input  wire        rst,
    input  wire [31:0] pc_next,
    output reg  [31:0] pc
);
    always @(posedge clk) begin
        if (rst)
            pc <= 32'h00000000; // Start at 0 for simple IMEM indexing
        else
            pc <= pc_next;
    end
endmodule


/*
pc reg has 3 inputs and 1 otpt. pc i soutput , pc next is input ; clk and rst are inputs.


input wire clk,
input wire rst,
input wire [31:0] pc_next,
output wire [31:0] pc


always @(posedge clk) begin
if(rst)
    pc <= 0
else
pc <= pc_next;
end

*/

