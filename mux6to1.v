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