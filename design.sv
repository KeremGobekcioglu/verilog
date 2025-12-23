// and_32bit.v - Structural implementation
module and_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] y
);
    // Use gate primitives for each bit
    and (y[0],  a[0],  b[0]);
    and (y[1],  a[1],  b[1]);
    and (y[2],  a[2],  b[2]);
    and (y[3],  a[3],  b[3]);
    and (y[4],  a[4],  b[4]);
    and (y[5],  a[5],  b[5]);
    and (y[6],  a[6],  b[6]);
    and (y[7],  a[7],  b[7]);
    and (y[8],  a[8],  b[8]);
    and (y[9],  a[9],  b[9]);
    and (y[10], a[10], b[10]);
    and (y[11], a[11], b[11]);
    and (y[12], a[12], b[12]);
    and (y[13], a[13], b[13]);
    and (y[14], a[14], b[14]);
    and (y[15], a[15], b[15]);
    and (y[16], a[16], b[16]);
    and (y[17], a[17], b[17]);
    and (y[18], a[18], b[18]);
    and (y[19], a[19], b[19]);
    and (y[20], a[20], b[20]);
    and (y[21], a[21], b[21]);
    and (y[22], a[22], b[22]);
    and (y[23], a[23], b[23]);
    and (y[24], a[24], b[24]);
    and (y[25], a[25], b[25]);
    and (y[26], a[26], b[26]);
    and (y[27], a[27], b[27]);
    and (y[28], a[28], b[28]);
    and (y[29], a[29], b[29]);
    and (y[30], a[30], b[30]);
    and (y[31], a[31], b[31]);

endmodule

// or_32bit.v - Structural implementation
module or_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] y
);
    // Use gate primitives for each bit
    or (y[0],  a[0],  b[0]);
    or (y[1],  a[1],  b[1]);
    or (y[2],  a[2],  b[2]);
    or (y[3],  a[3],  b[3]);
    or (y[4],  a[4],  b[4]);
    or (y[5],  a[5],  b[5]);
    or (y[6],  a[6],  b[6]);
    or (y[7],  a[7],  b[7]);
    or (y[8],  a[8],  b[8]);
    or (y[9],  a[9],  b[9]);
    or (y[10], a[10], b[10]);
    or (y[11], a[11], b[11]);
    or (y[12], a[12], b[12]);
    or (y[13], a[13], b[13]);
    or (y[14], a[14], b[14]);
    or (y[15], a[15], b[15]);
    or (y[16], a[16], b[16]);
    or (y[17], a[17], b[17]);
    or (y[18], a[18], b[18]);
    or (y[19], a[19], b[19]);
    or (y[20], a[20], b[20]);
    or (y[21], a[21], b[21]);
    or (y[22], a[22], b[22]);
    or (y[23], a[23], b[23]);
    or (y[24], a[24], b[24]);
    or (y[25], a[25], b[25]);
    or (y[26], a[26], b[26]);
    or (y[27], a[27], b[27]);
    or (y[28], a[28], b[28]);
    or (y[29], a[29], b[29]);
    or (y[30], a[30], b[30]);
    or (y[31], a[31], b[31]);

endmodule

// xor_32bit.v - Structural implementation
module xor_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] y
);
    // Use gate primitives for each bit
    xor (y[0],  a[0],  b[0]);
    xor (y[1],  a[1],  b[1]);
    xor (y[2],  a[2],  b[2]);
    xor (y[3],  a[3],  b[3]);
    xor (y[4],  a[4],  b[4]);
    xor (y[5],  a[5],  b[5]);
    xor (y[6],  a[6],  b[6]);
    xor (y[7],  a[7],  b[7]);
    xor (y[8],  a[8],  b[8]);
    xor (y[9],  a[9],  b[9]);
    xor (y[10], a[10], b[10]);
    xor (y[11], a[11], b[11]);
    xor (y[12], a[12], b[12]);
    xor (y[13], a[13], b[13]);
    xor (y[14], a[14], b[14]);
    xor (y[15], a[15], b[15]);
    xor (y[16], a[16], b[16]);
    xor (y[17], a[17], b[17]);
    xor (y[18], a[18], b[18]);
    xor (y[19], a[19], b[19]);
    xor (y[20], a[20], b[20]);
    xor (y[21], a[21], b[21]);
    xor (y[22], a[22], b[22]);
    xor (y[23], a[23], b[23]);
    xor (y[24], a[24], b[24]);
    xor (y[25], a[25], b[25]);
    xor (y[26], a[26], b[26]);
    xor (y[27], a[27], b[27]);
    xor (y[28], a[28], b[28]);
    xor (y[29], a[29], b[29]);
    xor (y[30], a[30], b[30]);
    xor (y[31], a[31], b[31]);

endmodule

// not_32bit.v - Structural implementation
module not_32bit(
    input  wire [31:0] a,
    output wire [31:0] y
);
    // Use gate primitives for each bit
    not (y[0],  a[0]);
    not (y[1],  a[1]);
    not (y[2],  a[2]);
    not (y[3],  a[3]);
    not (y[4],  a[4]);
    not (y[5],  a[5]);
    not (y[6],  a[6]);
    not (y[7],  a[7]);
    not (y[8],  a[8]);
    not (y[9],  a[9]);
    not (y[10], a[10]);
    not (y[11], a[11]);
    not (y[12], a[12]);
    not (y[13], a[13]);
    not (y[14], a[14]);
    not (y[15], a[15]);
    not (y[16], a[16]);
    not (y[17], a[17]);
    not (y[18], a[18]);
    not (y[19], a[19]);
    not (y[20], a[20]);
    not (y[21], a[21]);
    not (y[22], a[22]);
    not (y[23], a[23]);
    not (y[24], a[24]);
    not (y[25], a[25]);
    not (y[26], a[26]);
    not (y[27], a[27]);
    not (y[28], a[28]);
    not (y[29], a[29]);
    not (y[30], a[30]);
    not (y[31], a[31]);

endmodule

// full_adder_1bit.v
module full_adder_1bit(
    input  wire a,
    input  wire b,
    input  wire cin,
    output wire sum,
    output wire cout
);
    wire axb, a_and_b, axb_and_cin;

    xor (axb, a, b);
    xor (sum, axb, cin);

    and (a_and_b, a, b);
    and (axb_and_cin, axb, cin);
    or  (cout, a_and_b, axb_and_cin);
endmodule

// adder_32bit.v
module adder_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] sum,
    output wire        carry_out
);
    wire [31:0] c; // carry chain

    // bit 0
    full_adder_1bit fa0(
        .a   (a[0]),
        .b   (b[0]),
        .cin (1'b0),
        .sum (sum[0]),
        .cout(c[0])
    );

    genvar i;
    generate
        for (i = 1; i < 32; i = i + 1) begin : gen_adder
            full_adder_1bit fai(
                .a   (a[i]),
                .b   (b[i]),
                .cin (c[i-1]),
                .sum (sum[i]),
                .cout(c[i])
            );
        end
    endgenerate

    assign carry_out = c[31];
endmodule

// subtractor_32bit.v - Structural implementation
// a - b = a + (~b + 1) using two's complement
module subtractor_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] difference,
    output wire        borrow_out
);
    wire [31:0] b_inv;
    wire [31:0] b_twos_comp;
    wire        carry_temp;

    // Invert b using NOT gates structurally
    not_32bit inverter(
        .a(b),
        .y(b_inv)
    );

    // Add 1 to get two's complement (~b + 1)
    adder_32bit add1(
        .a        (b_inv),
        .b        (32'b00000000000000000000000000000001),
        .sum      (b_twos_comp),
        .carry_out(carry_temp)
    );

    // Add a + (~b + 1)
    adder_32bit add2(
        .a        (a),
        .b        (b_twos_comp),
        .sum      (difference),
        .carry_out(borrow_out)
    );

endmodule

// slt_32bit.v - Structural signed comparison (a < b)
// Returns 32'd1 if a < b (signed), else 32'd0
module slt_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] y
);
    wire [31:0] diff;
    wire        borrow;
    
    // Compute a - b
    subtractor_32bit sub(
        .a         (a),
        .b         (b),
        .difference(diff),
        .borrow_out(borrow)
    );

    // For signed comparison:
    // If signs differ: a < b when a is negative (a[31] == 1)
    // If signs same: a < b when difference is negative (diff[31] == 1)
    
    wire signs_differ;
    wire signs_same;
    wire a_negative;
    wire diff_negative;
    wire lt_diff_signs;
    wire lt_same_signs;
    wire result_bit;
    
    // Check if signs differ
    xor (signs_differ, a[31], b[31]);
    not (signs_same, signs_differ);
    
    // a is negative
    and (a_negative, a[31], 1'b1);
    
    // diff is negative
    and (diff_negative, diff[31], 1'b1);
    
    // If signs differ, result = a[31]
    and (lt_diff_signs, signs_differ, a_negative);
    
    // If signs same, result = diff[31]
    and (lt_same_signs, signs_same, diff_negative);
    
    // Final result
    or (result_bit, lt_diff_signs, lt_same_signs);
    
    // Output: bit 0 = result, rest = 0
    assign y[0] = result_bit;
    assign y[1] = 1'b0;
    assign y[2] = 1'b0;
    assign y[3] = 1'b0;
    assign y[4] = 1'b0;
    assign y[5] = 1'b0;
    assign y[6] = 1'b0;
    assign y[7] = 1'b0;
    assign y[8] = 1'b0;
    assign y[9] = 1'b0;
    assign y[10] = 1'b0;
    assign y[11] = 1'b0;
    assign y[12] = 1'b0;
    assign y[13] = 1'b0;
    assign y[14] = 1'b0;
    assign y[15] = 1'b0;
    assign y[16] = 1'b0;
    assign y[17] = 1'b0;
    assign y[18] = 1'b0;
    assign y[19] = 1'b0;
    assign y[20] = 1'b0;
    assign y[21] = 1'b0;
    assign y[22] = 1'b0;
    assign y[23] = 1'b0;
    assign y[24] = 1'b0;
    assign y[25] = 1'b0;
    assign y[26] = 1'b0;
    assign y[27] = 1'b0;
    assign y[28] = 1'b0;
    assign y[29] = 1'b0;
    assign y[30] = 1'b0;
    assign y[31] = 1'b0;

endmodule

// mux2to1_1bit.v
module mux2to1_1bit(
    input  wire in0,
    input  wire in1,
    input  wire sel,
    output wire out
);
    wire nsel, w0, w1;

    not (nsel, sel);
    and (w0, in0, nsel);
    and (w1, in1, sel);
    or  (out, w0, w1);
endmodule

// mux2to1_5bit.v
module mux2to1_5bit(
    input  wire [4:0] input0,  // rt (I-type)
    input  wire [4:0] input1,  // rd (R-type)
    input  wire       select,  // RegDst
    output wire [4:0] out
);
    mux2to1_1bit m0(input0[0], input1[0], select, out[0]);
    mux2to1_1bit m1(input0[1], input1[1], select, out[1]);
    mux2to1_1bit m2(input0[2], input1[2], select, out[2]);
    mux2to1_1bit m3(input0[3], input1[3], select, out[3]);
    mux2to1_1bit m4(input0[4], input1[4], select, out[4]);
endmodule

// mux2to1_6bit.v
module mux2to1_6bit(
    input  wire [5:0] input0,  // funct
    input  wire [5:0] input1,  // opcode
    input  wire       select,  // 1 when alu_op == 11
    output wire [5:0] out
);
    // Instantiate 6 1-bit muxes
    mux2to1_1bit m0(.in0(input0[0]), .in1(input1[0]), .sel(select), .out(out[0]));
    mux2to1_1bit m1(.in0(input0[1]), .in1(input1[1]), .sel(select), .out(out[1]));
    mux2to1_1bit m2(.in0(input0[2]), .in1(input1[2]), .sel(select), .out(out[2]));
    mux2to1_1bit m3(.in0(input0[3]), .in1(input1[3]), .sel(select), .out(out[3]));
    mux2to1_1bit m4(.in0(input0[4]), .in1(input1[4]), .sel(select), .out(out[4]));
    mux2to1_1bit m5(.in0(input0[5]), .in1(input1[5]), .sel(select), .out(out[5]));
endmodule

// mux2to1_32bit.v
module mux2to1_32bit(
    input  wire [31:0] input0,   // register data
    input  wire [31:0] input1,   // immediate
    input  wire        select,   // ALUSrc
    output wire [31:0] out
);
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : gen_mux
            mux2to1_1bit m (
                .in0 (input0[i]),
                .in1 (input1[i]),
                .sel (select),
                .out (out[i])
            );
        end
    endgenerate
endmodule

// mux6to1_32bit.v - 6-input 32-bit multiplexer for ALU
// select: 4-bit control (we only use specific patterns)
module mux6to1_32bit(
    input  wire [31:0] in0,    // AND result
    input  wire [31:0] in1,    // OR result
    input  wire [31:0] in2,    // ADD result
    input  wire [31:0] in3,    // XOR result
    input  wire [31:0] in4,    // SUB result
    input  wire [31:0] in5,    // SLT result
    input  wire [3:0]  select, // ALU control
    output wire [31:0] out
);
    // Decode select signals
    // 0000 -> AND
    // 0001 -> OR
    // 0010 -> ADD
    // 0011 -> XOR
    // 0110 -> SUB
    // 0111 -> SLT
    
    wire sel_and, sel_or, sel_add, sel_xor, sel_sub, sel_slt;
    wire [31:0] and_out, or_out, add_out, xor_out, sub_out, slt_out;
    
    // Decode: Check if select matches each pattern
    wire s3, s2, s1, s0;
    wire ns3, ns2, ns1, ns0;
    
    assign s3 = select[3];
    assign s2 = select[2];
    assign s1 = select[1];
    assign s0 = select[0];
    
    not (ns3, s3);
    not (ns2, s2);
    not (ns1, s1);
    not (ns0, s0);
    
    // sel_and = 0000
    wire w_and_0, w_and_1, w_and_2;
    and (w_and_0, ns3, ns2);
    and (w_and_1, ns1, ns0);
    and (sel_and, w_and_0, w_and_1);
    
    // sel_or = 0001
    wire w_or_0, w_or_1, w_or_2;
    and (w_or_0, ns3, ns2);
    and (w_or_1, ns1, s0);
    and (sel_or, w_or_0, w_or_1);
    
    // sel_add = 0010
    wire w_add_0, w_add_1, w_add_2;
    and (w_add_0, ns3, ns2);
    and (w_add_1, s1, ns0);
    and (sel_add, w_add_0, w_add_1);
    
    // sel_xor = 0011
    wire w_xor_0, w_xor_1, w_xor_2;
    and (w_xor_0, ns3, ns2);
    and (w_xor_1, s1, s0);
    and (sel_xor, w_xor_0, w_xor_1);
    
    // sel_sub = 0110
    wire w_sub_0, w_sub_1, w_sub_2;
    and (w_sub_0, ns3, s2);
    and (w_sub_1, s1, ns0);
    and (sel_sub, w_sub_0, w_sub_1);
    
    // sel_slt = 0111
    wire w_slt_0, w_slt_1, w_slt_2;
    and (w_slt_0, ns3, s2);
    and (w_slt_1, s1, s0);
    and (sel_slt, w_slt_0, w_slt_1);
    
    // Gate each input with its select
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : mux_bits
            and (and_out[i], in0[i], sel_and);
            and (or_out[i],  in1[i], sel_or);
            and (add_out[i], in2[i], sel_add);
            and (xor_out[i], in3[i], sel_xor);
            and (sub_out[i], in4[i], sel_sub);
            and (slt_out[i], in5[i], sel_slt);
            
            // OR all together
            wire temp1, temp2, temp3, temp4, temp5;
            or (temp1, and_out[i], or_out[i]);
            or (temp2, temp1, add_out[i]);
            or (temp3, temp2, xor_out[i]);
            or (temp4, temp3, sub_out[i]);
            or (out[i], temp4, slt_out[i]);
        end
    endgenerate

endmodule

// sign_extender.v - STRUCTURAL FIX
module sign_extender(
    input  wire [15:0] immediate_in,
    output wire [31:0] immediate_out
);

    wire sign_bit = immediate_in[15];
    
    // Lower 16 bits [15:0]: Direct connection (simple routing is allowed) [cite: 332]
    assign immediate_out[15:0] = immediate_in;

    // Upper 16 bits [31:16]: Structurally replicate sign_bit (immediate_in[15]) [cite: 331]
    
    // Explicitly connect each bit to the sign_bit
    // This maintains the structural intent of bit replication without high-level operators.
    assign immediate_out[16] = sign_bit;
    assign immediate_out[17] = sign_bit;
    assign immediate_out[18] = sign_bit;
    assign immediate_out[19] = sign_bit;
    assign immediate_out[20] = sign_bit;
    assign immediate_out[21] = sign_bit;
    assign immediate_out[22] = sign_bit;
    assign immediate_out[23] = sign_bit;
    assign immediate_out[24] = sign_bit;
    assign immediate_out[25] = sign_bit;
    assign immediate_out[26] = sign_bit;
    assign immediate_out[27] = sign_bit;
    assign immediate_out[28] = sign_bit;
    assign immediate_out[29] = sign_bit;
    assign immediate_out[30] = sign_bit;
    assign immediate_out[31] = sign_bit;

endmodule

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

// alu_control.v - Structural implementation
// Generates ALU control from alu_op and funct/opcode field
// PDF-compliant: uses funct for both R-type (actual funct) and I-type (opcode bits [5:0])
module alu_control(
    input  wire [1:0] alu_op,
    input  wire [5:0] funct,       // For R-type: actual funct field
                                   // For I-type: opcode field (instruction[5:0])
    output wire [3:0] alu_control  // to ALU
);
    wire [5:0] n_funct;
    
    // Invert funct bits
    not (n_funct[0], funct[0]);
    not (n_funct[1], funct[1]);
    not (n_funct[2], funct[2]);
    not (n_funct[3], funct[3]);
    not (n_funct[4], funct[4]);
    not (n_funct[5], funct[5]);
    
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
    
    // For alu_op = 11 (ANDI/ORI/XORI): decode funct as opcode field
    wire [3:0] ctrl_11;
    wire is_andi_op, is_ori_op, is_xori_op;
    
    // ANDI: 001100 (opcode 12)
    wire andi_o0, andi_o1, andi_o2, andi_o3;
    and (andi_o0, n_funct[5], n_funct[4]);
    and (andi_o1, funct[3], funct[2]);
    and (andi_o2, n_funct[1], n_funct[0]);
    and (andi_o3, andi_o0, andi_o1);
    and (is_andi_op, andi_o3, andi_o2);
    
    // ORI: 001101 (opcode 13)
    wire ori_o0, ori_o1, ori_o2, ori_o3;
    and (ori_o0, n_funct[5], n_funct[4]);
    and (ori_o1, funct[3], funct[2]);
    and (ori_o2, n_funct[1], funct[0]);
    and (ori_o3, ori_o0, ori_o1);
    and (is_ori_op, ori_o3, ori_o2);
    
    // XORI: 001110 (opcode 14)
    wire xori_o0, xori_o1, xori_o2, xori_o3;
    and (xori_o0, n_funct[5], n_funct[4]);
    and (xori_o1, funct[3], funct[2]);
    and (xori_o2, funct[1], n_funct[0]);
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

// alu.v - Structural implementation
module alu(
    input  wire [31:0] a,           // rs
    input  wire [31:0] b,           // rt or immediate
    input  wire [3:0]  alu_control, // ALU control code
    output wire [31:0] result,
    output wire        zero
);
    // Compute all operations in parallel
    wire [31:0] and_res, or_res, xor_res;
    wire [31:0] add_res, sub_res, slt_res;
    wire        add_cout, sub_borrow;

    // Instantiate operation modules
    and_32bit      u_and (
        .a(a),
        .b(b),
        .y(and_res)
    );
    
    or_32bit       u_or (
        .a(a),
        .b(b),
        .y(or_res)
    );
    
    xor_32bit      u_xor (
        .a(a),
        .b(b),
        .y(xor_res)
    );
    
    adder_32bit    u_add (
        .a(a),
        .b(b),
        .sum(add_res),
        .carry_out(add_cout)
    );
    
    subtractor_32bit u_sub(
        .a(a),
        .b(b),
        .difference(sub_res),
        .borrow_out(sub_borrow)
    );
    
    slt_32bit      u_slt (
        .a(a),
        .b(b),
        .y(slt_res)
    );

    // Select result based on alu_control using structural mux
    mux6to1_32bit result_mux(
        .in0   (and_res),      // 0000
        .in1   (or_res),       // 0001
        .in2   (add_res),      // 0010
        .in3   (xor_res),      // 0011
        .in4   (sub_res),      // 0110
        .in5   (slt_res),      // 0111
        .select(alu_control),
        .out   (result)
    );

    // Zero flag: result == 0
    // Use NOR of all bits
    wire [31:0] result_or_tree;
    
    or (result_or_tree[0], result[0], result[1]);
    
    genvar i;
    generate
        for (i = 1; i < 31; i = i + 1) begin : or_tree
            or (result_or_tree[i], result_or_tree[i-1], result[i+1]);
        end
    endgenerate
    
    // Zero = NOT(any bit is 1)
    not (zero, result_or_tree[30]);

endmodule

// mips_single_cycle_datapath.v
module mips_single_cycle_datapath(
    input  wire        clk,
    input  wire        reset,
    input  wire [31:0] instruction,  // external input
    output wire [31:0] alu_result,   // ALU output
    output wire [31:0] write_data    // data written to register file
);
    // instruction fields
    wire [5:0] opcode  = instruction[31:26];
    wire [4:0] rs      = instruction[25:21];
    wire [4:0] rt      = instruction[20:16];
    wire [4:0] rd      = instruction[15:11];
    wire [4:0] shamt   = instruction[10:6]; // not used
    wire [5:0] funct   = instruction[5:0];
    wire [15:0] imm16  = instruction[15:0];

    // control signals
    wire       reg_dst;
    wire       alu_src;
    wire       reg_write;
    wire [1:0] alu_op;
    wire [3:0] alu_ctrl;

    // register file wires
    wire [4:0] write_reg;
    wire [31:0] reg_read_data1;
    wire [31:0] reg_read_data2;

    // immediate
    wire [31:0] sign_ext_imm;
    wire [31:0] alu_b_input;
    wire        zero_flag;

    // MAIN CONTROL
    control_unit CU(
        .opcode    (opcode),
        .reg_dst   (reg_dst),
        .alu_src   (alu_src),
        .reg_write (reg_write),
        .alu_op    (alu_op)
    );

    // RegDst mux: select rd (R-type) or rt (I-type)
    mux2to1_5bit mux_regdst(
        .input0 (rt),
        .input1 (rd),
        .select (reg_dst),
        .out    (write_reg)
    );

    // SIGN EXTENDER
    sign_extender SE(
        .immediate_in  (imm16),
        .immediate_out (sign_ext_imm)
    );

    // REGISTER FILE
    register_file RF(
        .clk        (clk),
        .reset      (reset),
        .reg_write  (reg_write),
        .read_reg1  (rs),
        .read_reg2  (rt),
        .write_reg  (write_reg),
        .write_data (write_data),
        .read_data1 (reg_read_data1),
        .read_data2 (reg_read_data2)
    );

    // ALUSrc mux: register vs immediate
    mux2to1_32bit mux_alusrc(
        .input0 (reg_read_data2),
        .input1 (sign_ext_imm),
        .select (alu_src),
        .out    (alu_b_input)
    );

    // Detect ALUOp == 11 (bitwise I-type instructions: ANDI/ORI/XORI)
    // is_itype_bitwise = alu_op[1] AND alu_op[0]
    wire is_itype_bitwise;
    and (is_itype_bitwise, alu_op[1], alu_op[0]);

    // MUX to select between funct and opcode for ALU control input
    // When alu_op == 11: use opcode (input1)
    // Otherwise: use funct (input0)
    wire [5:0] alu_control_input;
    mux2to1_6bit mux_alu_funct(
        .input0 (funct),              // Use funct for R-type (alu_op = 10)
        .input1 (opcode),             // Use opcode for I-type bitwise (alu_op = 11)
        .select (is_itype_bitwise),   // Select based on alu_op == 11
        .out    (alu_control_input)
    );

    // ALU CONTROL
    alu_control ALUCTL(
        .alu_op      (alu_op),
        .funct       (alu_control_input),  // Either funct or opcode, selected structurally
        .alu_control (alu_ctrl)
    );

    // ALU
    alu ALU(
        .a           (reg_read_data1),
        .b           (alu_b_input),
        .alu_control (alu_ctrl),
        .result      (alu_result),
        .zero        (zero_flag)
    );

    // Write-back data: direct ALU result
    assign write_data = alu_result;

endmodule
