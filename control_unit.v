// control_unit.v - Structural implementation
// Decodes opcode -> RegDst, ALUSrc, RegWrite, ALUOp
module control_unit(
    input  wire [5:0] opcode,
    output wire       reg_dst,    // 0: rt, 1: rd
    output wire       alu_src,    // 0: register, 1: immediate
    output wire       reg_write,  // enable RF write
    output wire [1:0] alu_op
);
    wire [5:0] n_opcode;
    wire is_rtype, is_addi, is_andi, is_ori, is_xori, is_slti;
    
    // Invert opcode bits
    not (n_opcode[0], opcode[0]);
    not (n_opcode[1], opcode[1]);
    not (n_opcode[2], opcode[2]);
    not (n_opcode[3], opcode[3]);
    not (n_opcode[4], opcode[4]);
    not (n_opcode[5], opcode[5]);
    
    // Decode R-type: 000000
    wire r0, r1, r2, r3, r4;
    and (r0, n_opcode[5], n_opcode[4]);
    and (r1, n_opcode[3], n_opcode[2]);
    and (r2, n_opcode[1], n_opcode[0]);
    and (r3, r0, r1);
    and (is_rtype, r3, r2);
    
    // Decode ADDI: 001000
    wire addi0, addi1, addi2, addi3, addi4;
    and (addi0, n_opcode[5], n_opcode[4]);
    and (addi1, opcode[3], n_opcode[2]);
    and (addi2, n_opcode[1], n_opcode[0]);
    and (addi3, addi0, addi1);
    and (is_addi, addi3, addi2);
    
    // Decode ANDI: 001100
    wire andi0, andi1, andi2, andi3, andi4;
    and (andi0, n_opcode[5], n_opcode[4]);
    and (andi1, opcode[3], opcode[2]);
    and (andi2, n_opcode[1], n_opcode[0]);
    and (andi3, andi0, andi1);
    and (is_andi, andi3, andi2);
    
    // Decode ORI: 001101
    wire ori0, ori1, ori2, ori3, ori4;
    and (ori0, n_opcode[5], n_opcode[4]);
    and (ori1, opcode[3], opcode[2]);
    and (ori2, n_opcode[1], opcode[0]);
    and (ori3, ori0, ori1);
    and (is_ori, ori3, ori2);
    
    // Decode XORI: 001110
    wire xori0, xori1, xori2, xori3, xori4;
    and (xori0, n_opcode[5], n_opcode[4]);
    and (xori1, opcode[3], opcode[2]);
    and (xori2, opcode[1], n_opcode[0]);
    and (xori3, xori0, xori1);
    and (is_xori, xori3, xori2);
    
    // Decode SLTI: 001010
    wire slti0, slti1, slti2, slti3, slti4;
    and (slti0, n_opcode[5], n_opcode[4]);
    and (slti1, opcode[3], n_opcode[2]);
    and (slti2, opcode[1], n_opcode[0]);
    and (slti3, slti0, slti1);
    and (is_slti, slti3, slti2);
    
    // RegDst: R-type => 1, I-type => 0
    // reg_dst = is_rtype
    assign reg_dst = is_rtype;
    
    // ALUSrc: I-type => 1, R-type => 0
    // alu_src = NOT(is_rtype)
    wire n_is_rtype;
    not (n_is_rtype, is_rtype);
    assign alu_src = n_is_rtype;
    
    // RegWrite: all our instructions write to register
    wire temp1, temp2, temp3, temp4, temp5;
    or (temp1, is_rtype, is_addi);
    or (temp2, temp1, is_andi);
    or (temp3, temp2, is_ori);
    or (temp4, temp3, is_xori);
    or (reg_write, temp4, is_slti);
    
    // ALUOp[1]:
    // R-type => 1, ANDI/ORI/XORI => 1, others => 0
    // alu_op[1] = is_rtype | is_andi | is_ori | is_xori
    wire bitwise_itype;
    wire temp_bitwise1, temp_bitwise2;
    or (temp_bitwise1, is_andi, is_ori);
    or (bitwise_itype, temp_bitwise1, is_xori);
    or (alu_op[1], is_rtype, bitwise_itype);
    
    // ALUOp[0]:
    // SLTI => 1, ANDI/ORI/XORI => 1, others => 0
    // alu_op[0] = is_slti | is_andi | is_ori | is_xori
    or (alu_op[0], is_slti, bitwise_itype);

endmodule