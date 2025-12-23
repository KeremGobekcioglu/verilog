module alu (
    input  wire [31:0] a,
    input  wire [31:0] b,
    input  wire [4:0]  shamt,
    input  wire [4:0]  sel,
    output wire [31:0] y,
    output wire        zero,
    output wire        lt_signed,
    output wire        lt_unsigned
);
    reg [31:0] result;
    assign y = result;
    assign zero = (result == 32'b0);
    assign lt_signed   = ($signed(a) < $signed(b));
    assign lt_unsigned = (a < b);

    always @(*) begin
        case(sel)
            5'b00000: result = a & b;          // AND
            5'b00001: result = a | b;          // OR
            5'b00010: result = a + b;          // ADD
            5'b00011: result = a ^ b;          // XOR
            5'b00100: result = ~(a | b);       // NOR
            5'b00110: result = a - b;          // SUB
            5'b00111: result = lt_signed ? 32'd1 : 32'd0;   // SLT
            5'b01000: result = lt_unsigned ? 32'd1 : 32'd0; // SLTU
            5'b01111: result = {b[15:0], 16'b0};            // LUI
            5'b10000: result = b << shamt;                  // SLL
            5'b10001: result = b >> shamt;                  // SRL
            5'b10010: result = $signed(b) >>> shamt;        // SRA
            default:  result = 32'b0;
        endcase
    end
endmodule