module alu_control (
    input  wire [3:0] alu_op,
    input  wire [5:0] funct,
    output reg  [4:0] alu_sel // [cite: 117-118]
);
    always @(*) begin
        case (alu_op)
            4'b0000: alu_sel = 5'b00010; // ADD (lw, sw, addi, addiu)
            4'b0001: alu_sel = 5'b00000; // ANDI
            4'b0101: alu_sel = 5'b00001; // ORI
            4'b0111: alu_sel = 5'b00011; // XORI
            4'b0011: alu_sel = 5'b00111; // SLTI
            4'b0100: alu_sel = 5'b01000; // SLTIU
            4'b0110: alu_sel = 5'b00110; // SUB (branches)
            4'b1111: alu_sel = 5'b01111; // LUI

            4'b0010: begin // R-type [cite: 11-15]
                case (funct)
                    6'b100000: alu_sel = 5'b00010; // ADD
                    6'b100010: alu_sel = 5'b00110; // SUB
                    6'b100100: alu_sel = 5'b00000; // AND
                    6'b100101: alu_sel = 5'b00001; // OR
                    6'b100110: alu_sel = 5'b00011; // XOR
                    6'b100111: alu_sel = 5'b00100; // NOR
                    6'b101010: alu_sel = 5'b00111; // SLT
                    6'b101011: alu_sel = 5'b01000; // SLTU
                    6'b000000, 6'b000100: alu_sel = 5'b10000; // SLL/SLLV
                    6'b000010, 6'b000110: alu_sel = 5'b10001; // SRL/SRLV
                    6'b000011, 6'b000111: alu_sel = 5'b10010; // SRA/SRAV
                    default:   alu_sel = 5'b00010;
                endcase
            end
            default: alu_sel = 5'b00010;
        endcase
    end
endmodule

/**
we have two inputs and one output:
inputs are alu op 4 bit and funct 6 bit.  outputs are alu selection 5 bit.

*/