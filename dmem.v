// dmem.v - Behavioral Data Memory [cite: 207]
module dmem (
    input  wire        clk,
    input  wire        mem_read,  // Read enable [cite: 211]
    input  wire        mem_write, // Write enable [cite: 213]
    input  wire [31:0] addr,      // Memory address from ALU [cite: 214]
    input  wire [31:0] wd,        // Data to write (from rt) [cite: 220]
    output wire [31:0] rd         // Data read from memory [cite: 223]
);
    reg [31:0] ram [0:1023]; // 1024 words of data memory [cite: 33]

    // Synchronous Write [cite: 7, 225]
    always @(posedge clk) begin
        if (mem_write)
            ram[addr[11:2]] <= wd;
    end

    // Combinational Read (standard for single-cycle) [cite: 225]
    assign rd = (mem_read) ? ram[addr[11:2]] : 32'b0;

endmodule



// there are 32 registers with 32 bytes. 

/*

module dmem(
input wire clk,
input wire mem_write,
input wire mem_read,
input wire [31:0] addr,
input wire [31:0] data_to_write,
output wire [31:0] data_read
reg [31:0] ram [0:1023];
always @(posedge clk) begin
    if(mem_write)
        ram[addr[11:2]] <= wd;
    end
    assign rd = if(mem_read) ram[addr[11:2]] else 32'b0;
endmodule
ram(addr[11:2]) <= wd*/