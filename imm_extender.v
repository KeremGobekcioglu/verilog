// imm_extender.v - Supports both Sign and Zero extension [cite: 152-162]
module imm_extender (
    input  wire [15:0] imm,      // 16-bit immediate [cite: 154]
    input  wire        sign_ext, // 1: Sign-extend, 0: Zero-extend [cite: 158]
    output wire [31:0] imm_ext   // 32-bit extended result [cite: 160]
);
    // Logic: If sign_ext is high, replicate MSB. Otherwise, pad with zeros.
    assign imm_ext = sign_ext ? {{16{imm[15]}}, imm} : {16'b0, imm};
endmodule


/*

this module is written to use if we exgtend with sign or not sign. 
remember we had this kind of thing before alu.
what we need , 

module imm(
input wire [15:0] imm,
input wire sign_ext , 
output wire [31:0] im_ext)

assign im_ext = sign_Ext ? {{16{imm[15]}}, imm}  : {16'b0, imm};

*/