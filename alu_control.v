// alu_control.v - Structural implementation
// Generates ALU control from alu_op and funct
module alu_control(
    input  wire [1:0] alu_op,
    input  wire [5:0] funct,       // R-type funct field or opcode for I-type
    input  wire [5:0] opcode,      // Need opcode to differentiate ANDI/ORI/XORI
    output wire [3:0] alu_control  // to ALU
);
    wire [5:0] n_funct;
    wire [5:0] n_opcode;
    
    // Invert funct bits
    not (n_funct[0], funct[0]);
    not (n_funct[1], funct[1]);
    not (n_funct[2], funct[2]);
    not (n_funct[3], funct[3]);
    not (n_funct[4], funct[4]);
    not (n_funct[5], funct[5]);
    
    // Invert opcode bits
    not (n_opcode[0], opcode[0]);
    not (n_opcode[1], opcode[1]);
    not (n_opcode[2], opcode[2]);
    not (n_opcode[3], opcode[3]);
    not (n_opcode[4], opcode[4]);
    not (n_opcode[5], opcode[5]);
    
    // Decode alu_op
    wire is_00, is_01, is_10, is_11;
    wire n_alu_op1, n_alu_op0;
    
    not (n_alu_op1, alu_op[1]);
    not (n_alu_op0, alu_op[0]);
    
    and (is_00, n_alu_op1, n_alu_op0); // ADDI
    and (is_01, n_alu_op1, alu_op[0]); // SLTI
    and (is_10, alu_op[1], n_alu_op0); // R-type
    and (is_11, alu_op[1], alu_op[0]); // ANDI/ORI/XORI
    
    // For alu_op = 00 (ADDI): output 0010 (ADD)
    wire [3:0] ctrl_00;
    assign ctrl_00[0] = 1'b0;
    assign ctrl_00[1] = 1'b1;
    assign ctrl_00[2] = 1'b0;
    assign ctrl_00[3] = 1'b0;
    
    // For alu_op = 01 (SLTI): output 0111 (SLT)
    wire [3:0] ctrl_01;
    assign ctrl_01[0] = 1'b1;
    assign ctrl_01[1] = 1'b1;
    assign ctrl_01[2] = 1'b1;
    assign ctrl_01[3] = 1'b0;
    
    // For alu_op = 10 (R-type): decode funct
    wire [3:0] ctrl_10;
    wire is_add_f, is_sub_f, is_and_f, is_or_f, is_xor_f, is_slt_f;
    
    // Decode funct = 100000 (ADD)
    wire add_f0, add_f1, add_f2, add_f3;
    and (add_f0, funct[5], n_funct[4]);
    and (add_f1, n_funct[3], n_funct[2]);
    and (add_f2, n_funct[1], n_funct[0]);
    and (add_f3, add_f0, add_f1);
    and (is_add_f, add_f3, add_f2);
    
    // Decode funct = 100010 (SUB)
    wire sub_f0, sub_f1, sub_f2, sub_f3;
    and (sub_f0, funct[5], n_funct[4]);
    and (sub_f1, n_funct[3], n_funct[2]);
    and (sub_f2, funct[1], n_funct[0]);
    and (sub_f3, sub_f0, sub_f1);
    and (is_sub_f, sub_f3, sub_f2);
    
    // Decode funct = 100100 (AND)
    wire and_f0, and_f1, and_f2, and_f3;
    and (and_f0, funct[5], n_funct[4]);
    and (and_f1, n_funct[3], funct[2]);
    and (and_f2, n_funct[1], n_funct[0]);
    and (and_f3, and_f0, and_f1);
    and (is_and_f, and_f3, and_f2);
    
    // Decode funct = 100101 (OR)
    wire or_f0, or_f1, or_f2, or_f3;
    and (or_f0, funct[5], n_funct[4]);
    and (or_f1, n_funct[3], funct[2]);
    and (or_f2, n_funct[1], funct[0]);
    and (or_f3, or_f0, or_f1);
    and (is_or_f, or_f3, or_f2);
    
    // Decode funct = 100110 (XOR)
    wire xor_f0, xor_f1, xor_f2, xor_f3;
    and (xor_f0, funct[5], n_funct[4]);
    and (xor_f1, n_funct[3], funct[2]);
    and (xor_f2, funct[1], n_funct[0]);
    and (xor_f3, xor_f0, xor_f1);
    and (is_xor_f, xor_f3, xor_f2);
    
    // Decode funct = 101010 (SLT)
    wire slt_f0, slt_f1, slt_f2, slt_f3;
    and (slt_f0, funct[5], n_funct[4]);
    and (slt_f1, funct[3], n_funct[2]);
    and (slt_f2, funct[1], n_funct[0]);
    and (slt_f3, slt_f0, slt_f1);
    and (is_slt_f, slt_f3, slt_f2);
    
    // Generate ctrl_10 based on funct
    // ADD -> 0010, SUB -> 0110, AND -> 0000, OR -> 0001, XOR -> 0011, SLT -> 0111
    wire [3:0] add_ctrl, sub_ctrl, and_ctrl, or_ctrl, xor_ctrl, slt_ctrl;
    
    // ADD: 0010
    and (add_ctrl[0], 1'b0, is_add_f);
    and (add_ctrl[1], 1'b1, is_add_f);
    and (add_ctrl[2], 1'b0, is_add_f);
    and (add_ctrl[3], 1'b0, is_add_f);
    
    // SUB: 0110
    and (sub_ctrl[0], 1'b0, is_sub_f);
    and (sub_ctrl[1], 1'b1, is_sub_f);
    and (sub_ctrl[2], 1'b1, is_sub_f);
    and (sub_ctrl[3], 1'b0, is_sub_f);
    
    // AND: 0000
    and (and_ctrl[0], 1'b0, is_and_f);
    and (and_ctrl[1], 1'b0, is_and_f);
    and (and_ctrl[2], 1'b0, is_and_f);
    and (and_ctrl[3], 1'b0, is_and_f);
    
    // OR: 0001
    and (or_ctrl[0], 1'b1, is_or_f);
    and (or_ctrl[1], 1'b0, is_or_f);
    and (or_ctrl[2], 1'b0, is_or_f);
    and (or_ctrl[3], 1'b0, is_or_f);
    
    // XOR: 0011
    and (xor_ctrl[0], 1'b1, is_xor_f);
    and (xor_ctrl[1], 1'b1, is_xor_f);
    and (xor_ctrl[2], 1'b0, is_xor_f);
    and (xor_ctrl[3], 1'b0, is_xor_f);
    
    // SLT: 0111
    and (slt_ctrl[0], 1'b1, is_slt_f);
    and (slt_ctrl[1], 1'b1, is_slt_f);
    and (slt_ctrl[2], 1'b1, is_slt_f);
    and (slt_ctrl[3], 1'b0, is_slt_f);
    
    // OR all together for ctrl_10
    wire [3:0] temp1, temp2, temp3, temp4, temp5;
    or (temp1[0], add_ctrl[0], sub_ctrl[0]);
    or (temp2[0], and_ctrl[0], or_ctrl[0]);
    or (temp3[0], xor_ctrl[0], slt_ctrl[0]);
    or (temp4[0], temp1[0], temp2[0]);
    or (ctrl_10[0], temp4[0], temp3[0]);
    
    or (temp1[1], add_ctrl[1], sub_ctrl[1]);
    or (temp2[1], and_ctrl[1], or_ctrl[1]);
    or (temp3[1], xor_ctrl[1], slt_ctrl[1]);
    or (temp4[1], temp1[1], temp2[1]);
    or (ctrl_10[1], temp4[1], temp3[1]);
    
    or (temp1[2], add_ctrl[2], sub_ctrl[2]);
    or (temp2[2], and_ctrl[2], or_ctrl[2]);
    or (temp3[2], xor_ctrl[2], slt_ctrl[2]);
    or (temp4[2], temp1[2], temp2[2]);
    or (ctrl_10[2], temp4[2], temp3[2]);
    
    or (temp1[3], add_ctrl[3], sub_ctrl[3]);
    or (temp2[3], and_ctrl[3], or_ctrl[3]);
    or (temp3[3], xor_ctrl[3], slt_ctrl[3]);
    or (temp4[3], temp1[3], temp2[3]);
    or (ctrl_10[3], temp4[3], temp3[3]);
    
    // For alu_op = 11 (ANDI/ORI/XORI): decode opcode
    wire [3:0] ctrl_11;
    wire is_andi_op, is_ori_op, is_xori_op;
    
    // ANDI: 001100
    wire andi_o0, andi_o1, andi_o2, andi_o3;
    and (andi_o0, n_opcode[5], n_opcode[4]);
    and (andi_o1, opcode[3], opcode[2]);
    and (andi_o2, n_opcode[1], n_opcode[0]);
    and (andi_o3, andi_o0, andi_o1);
    and (is_andi_op, andi_o3, andi_o2);
    
    // ORI: 001101
    wire ori_o0, ori_o1, ori_o2, ori_o3;
    and (ori_o0, n_opcode[5], n_opcode[4]);
    and (ori_o1, opcode[3], opcode[2]);
    and (ori_o2, n_opcode[1], opcode[0]);
    and (ori_o3, ori_o0, ori_o1);
    and (is_ori_op, ori_o3, ori_o2);
    
    // XORI: 001110
    wire xori_o0, xori_o1, xori_o2, xori_o3;
    and (xori_o0, n_opcode[5], n_opcode[4]);
    and (xori_o1, opcode[3], opcode[2]);
    and (xori_o2, opcode[1], n_opcode[0]);
    and (xori_o3, xori_o0, xori_o1);
    and (is_xori_op, xori_o3, xori_o2);
    
    // ANDI -> 0000, ORI -> 0001, XORI -> 0011
    wire [3:0] andi_ctrl_11, ori_ctrl_11, xori_ctrl_11;
    
    and (andi_ctrl_11[0], 1'b0, is_andi_op);
    and (andi_ctrl_11[1], 1'b0, is_andi_op);
    and (andi_ctrl_11[2], 1'b0, is_andi_op);
    and (andi_ctrl_11[3], 1'b0, is_andi_op);
    
    and (ori_ctrl_11[0], 1'b1, is_ori_op);
    and (ori_ctrl_11[1], 1'b0, is_ori_op);
    and (ori_ctrl_11[2], 1'b0, is_ori_op);
    and (ori_ctrl_11[3], 1'b0, is_ori_op);
    
    and (xori_ctrl_11[0], 1'b1, is_xori_op);
    and (xori_ctrl_11[1], 1'b1, is_xori_op);
    and (xori_ctrl_11[2], 1'b0, is_xori_op);
    and (xori_ctrl_11[3], 1'b0, is_xori_op);
    
    wire [3:0] temp_11_1, temp_11_2;
    or (temp_11_1[0], andi_ctrl_11[0], ori_ctrl_11[0]);
    or (ctrl_11[0], temp_11_1[0], xori_ctrl_11[0]);
    
    or (temp_11_1[1], andi_ctrl_11[1], ori_ctrl_11[1]);
    or (ctrl_11[1], temp_11_1[1], xori_ctrl_11[1]);
    
    or (temp_11_1[2], andi_ctrl_11[2], ori_ctrl_11[2]);
    or (ctrl_11[2], temp_11_1[2], xori_ctrl_11[2]);
    
    or (temp_11_1[3], andi_ctrl_11[3], ori_ctrl_11[3]);
    or (ctrl_11[3], temp_11_1[3], xori_ctrl_11[3]);
    
    // Final mux: select based on alu_op
    wire [3:0] gated_00, gated_01, gated_10, gated_11;
    
    and (gated_00[0], ctrl_00[0], is_00);
    and (gated_00[1], ctrl_00[1], is_00);
    and (gated_00[2], ctrl_00[2], is_00);
    and (gated_00[3], ctrl_00[3], is_00);
    
    and (gated_01[0], ctrl_01[0], is_01);
    and (gated_01[1], ctrl_01[1], is_01);
    and (gated_01[2], ctrl_01[2], is_01);
    and (gated_01[3], ctrl_01[3], is_01);
    
    and (gated_10[0], ctrl_10[0], is_10);
    and (gated_10[1], ctrl_10[1], is_10);
    and (gated_10[2], ctrl_10[2], is_10);
    and (gated_10[3], ctrl_10[3], is_10);
    
    and (gated_11[0], ctrl_11[0], is_11);
    and (gated_11[1], ctrl_11[1], is_11);
    and (gated_11[2], ctrl_11[2], is_11);
    and (gated_11[3], ctrl_11[3], is_11);
    
    wire [3:0] out_temp1, out_temp2;
    or (out_temp1[0], gated_00[0], gated_01[0]);
    or (out_temp2[0], gated_10[0], gated_11[0]);
    or (alu_control[0], out_temp1[0], out_temp2[0]);
    
    or (out_temp1[1], gated_00[1], gated_01[1]);
    or (out_temp2[1], gated_10[1], gated_11[1]);
    or (alu_control[1], out_temp1[1], out_temp2[1]);
    
    or (out_temp1[2], gated_00[2], gated_01[2]);
    or (out_temp2[2], gated_10[2], gated_11[2]);
    or (alu_control[2], out_temp1[2], out_temp2[2]);
    
    or (out_temp1[3], gated_00[3], gated_01[3]);
    or (out_temp2[3], gated_10[3], gated_11[3]);
    or (alu_control[3], out_temp1[3], out_temp2[3]);

endmodule