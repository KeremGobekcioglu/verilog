// shifter.v - Handles all MIPS shift operations
module shifter (
    input  wire [31:0] a,      // The value to be shifted (from rt)
    input  wire [4:0]  shamt,  // Shift amount (from instruction or rs[4:0])
    input  wire [1:0]  mode,   // 00: SLL, 01: SRL, 10: SRA
    output reg  [31:0] y
);
    // Behavioral modeling is excellent for the shifter logic
    always @(*) begin
        case(mode)
            2'b00: y = a << shamt;              // Logical Left
            2'b01: y = a >> shamt;              // Logical Right
            2'b10: y = $signed(a) >>> shamt;    // Arithmetic Right (keeps sign)
            default: y = a;
        endcase
    end
endmodule