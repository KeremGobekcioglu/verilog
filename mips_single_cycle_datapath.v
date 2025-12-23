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