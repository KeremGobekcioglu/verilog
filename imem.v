// imem.v - Behavioral Instruction Memory [cite: 200]
module imem (
    input  wire [31:0] addr,  // Address from the PC register [cite: 201]
    output wire [31:0] instr  // 32-bit instruction word [cite: 203]
);
    // memory array: 1024 words of 32-bit memory [cite: 205]
    reg [31:0] rom [0:1023]; 

    // initialize memory from a file for simulation 
    initial begin
        // ensure you have a "prog.hex" file in your project directory
        $readmemh("prog.hex", rom); 
    end

    // Word-aligned reading 
    // Since each memory index is a 4-byte word, we divide the byte-address by 4
    // using a bit-slice [11:2] to ignore the last two bits (00, 01, 10, 11).
    assign instr = rom[addr[11:2]]; 

endmodule