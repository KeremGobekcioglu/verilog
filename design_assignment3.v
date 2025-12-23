// ============================================================
// design_assignment3.v
// Single-Cycle MIPS32 CPU + all submodules (Assignment 3)
// Top module: mips_cpu
// ============================================================

// ------------------------------------------------------------
// 1) Top-level CPU
// ------------------------------------------------------------
module mips_cpu (
    input wire clk,
    input wire rst,               // Active-high synchronous reset
    output wire [31:0] dbg_pc,    // Debug output for PC
    output wire [31:0] dbg_instr  // Debug output for Instruction
);

    // --- 1. Instruction Fetch (IF) ---
    wire [31:0] pc, pc_next, pc_plus_4, instr;
    assign dbg_pc    = pc;
    assign dbg_instr = instr;

    pc_reg pc_u (
        .clk(clk),
        .rst(rst),
        .pc_next(pc_next),
        .pc(pc)
    );

    add32 pc_a (
        .a(pc),
        .b(32'd4),
        .y(pc_plus_4)
    );

    imem i_m (
        .addr(pc),
        .instr(instr)
    );

    // --- 2. Decode & Control (ID) ---
    wire [5:0] op    = instr[31:26];
    wire [4:0] rs    = instr[25:21];
    wire [4:0] rt    = instr[20:16];
    wire [4:0] rd    = instr[15:11];
    wire [4:0] shamt = instr[10:6];
    wire [5:0] funct = instr[5:0];
    wire [15:0] imm  = instr[15:0];
    wire        r_type  = (op == 6'b000000);
    wire        is_jalr = r_type && (funct == 6'b001001);

    wire reg_dst, alu_src, mem_to_reg, reg_write;
    wire mem_read, mem_write, branch, jump, link, jr;
    wire [2:0] branch_type;
    wire [3:0] alu_op;
    wire [4:0] alu_sel;

    control_unit cu (
        .op(op), .funct(funct), .rt(rt),
        .reg_dst(reg_dst), .alu_src(alu_src), .mem_to_reg(mem_to_reg),
        .reg_write(reg_write), .mem_read(mem_read), .mem_write(mem_write),
        .branch(branch), .branch_type(branch_type), .jump(jump),
        .link(link), .jr(jr), .alu_op(alu_op)
    );

    alu_control ac (
        .alu_op(alu_op),
        .funct(funct),
        .alu_sel(alu_sel)
    );

    // Register File wiring
    wire [4:0]  write_reg;
    wire [31:0] write_data, rd1, rd2;
    // JAL writes to $31, JALR writes to rd
    assign write_reg = link
                       ? (is_jalr ? rd : 5'd31)
                       : (reg_dst ? rd : rt);

    // reg_file wrapper around register_file
    reg_file rf (
        .clk(clk), .rst(rst), .we(reg_write),
        .ra1(rs), .ra2(rt), .wa(write_reg), .wd(write_data),
        .rd1(rd1), .rd2(rd2)
    );

    // --- 3. Execute (EX) ---
    wire [31:0] imm_ext, alu_b, alu_y;
    wire zero, lt_s, lt_u;

    // andi, ori, xori use zero extension; others use sign extension
    wire use_sign_ext = !(op == 6'b001100 || op == 6'b001101 || op == 6'b001110);
    imm_extender ext (
        .imm(imm),
        .sign_ext(use_sign_ext),
        .imm_ext(imm_ext)
    );

    // ALUSrc mux and compare-vs-zero branch handling
    wire is_cmp_zero_branch = (op == 6'b000001) | (op == 6'b000110) | (op == 6'b000111);
    assign alu_b = is_cmp_zero_branch ? 32'b0 :
                   (alu_src ? imm_ext : rd2);

    // For *v shifts, use rs[4:0] as shamt; otherwise use instruction shamt field
    wire [4:0] final_shamt =
        (r_type && (funct[5:3] == 3'b000 && funct[2] == 1'b1)) ? rd1[4:0] : shamt;

    alu main_alu (
        .a(rd1), .b(alu_b), .shamt(final_shamt), .sel(alu_sel),
        .y(alu_y), .zero(zero), .lt_signed(lt_s), .lt_unsigned(lt_u)
    );

    // --- 4. Memory & Writeback (MEM/WB) ---
    wire [31:0] mem_rd;
    dmem data_mem (
        .clk(clk), .mem_read(mem_read), .mem_write(mem_write),
        .addr(alu_y), .wd(rd2), .rd(mem_rd)
    );

    // Write-back mux: ALU vs Mem vs Link (PC+4)
    assign write_data = link ? pc_plus_4 :
                        (mem_to_reg ? mem_rd : alu_y);

    // --- 5. Next PC Logic ---
    wire branch_taken = branch & (
        (branch_type == 3'b000 &&  zero)                 ? 1'b1 : // beq
        (branch_type == 3'b001 && !zero)                 ? 1'b1 : // bne
        (branch_type == 3'b010 &&  lt_s)                 ? 1'b1 : // bltz
        (branch_type == 3'b011 && !lt_s)                 ? 1'b1 : // bgez
        (branch_type == 3'b100 && (zero |  lt_s))        ? 1'b1 : // blez
        (branch_type == 3'b101 && (!zero & !lt_s))       ? 1'b1 : // bgtz
        1'b0
    );

    wire [31:0] branch_target, jump_target;
    add32 br_add (
        .a(pc_plus_4),
        .b({imm_ext[29:0], 2'b00}),
        .y(branch_target)
    );
    assign jump_target = {pc_plus_4[31:28], instr[25:0], 2'b00};

    assign pc_next = jr           ? rd1         :
                     jump         ? jump_target :
                     branch_taken ? branch_target :
                     pc_plus_4;

endmodule


// ------------------------------------------------------------
// 2) PC register
// ------------------------------------------------------------
module pc_reg (
    input  wire        clk,
    input  wire        rst,
    input  wire [31:0] pc_next,
    output reg  [31:0] pc
);
    always @(posedge clk) begin
        if (rst)
            pc <= 32'h00000000;   // start at 0 for simple IMEM indexing
        else
            pc <= pc_next;
    end
endmodule


// ------------------------------------------------------------
// 3) Instruction memory (IMEM)
// ------------------------------------------------------------
module imem (
    input  wire [31:0] addr,   // word-aligned address
    output wire [31:0] instr
);
    reg [31:0] rom [0:1023];

    // Optional program load; adjust file name as needed
    initial begin
        // $readmemh("prog.hex", rom);
    end

    // Word index from addr[11:2] (4-byte words)
    assign instr = rom[addr[11:2]];
endmodule


// ------------------------------------------------------------
// 4) Data memory (DMEM)
// ------------------------------------------------------------
module dmem (
    input  wire        clk,
    input  wire        mem_read,
    input  wire        mem_write,
    input  wire [31:0] addr,
    input  wire [31:0] wd,
    output wire [31:0] rd
);
    reg [31:0] ram [0:1023];

    // Synchronous write
    always @(posedge clk) begin
        if (mem_write)
            ram[addr[11:2]] <= wd;
    end

    // Combinational read
    assign rd = mem_read ? ram[addr[11:2]] : 32'b0;
endmodule


// ------------------------------------------------------------
// 5) Register file + wrapper
// ------------------------------------------------------------
module register_file(
    input  wire        clk,
    input  wire        reset,
    input  wire        reg_write,
    input  wire [4:0]  read_reg1,
    input  wire [4:0]  read_reg2,
    input  wire [4:0]  write_reg,
    input  wire [31:0] write_data,
    output wire [31:0] read_data1,
    output wire [31:0] read_data2
);
    reg [31:0] regs [31:0];
    integer i;

    // Synchronous write + reset
    always @(posedge clk) begin
        if (reset) begin
            for (i = 0; i < 32; i = i + 1)
                regs[i] <= 32'b0;
        end else begin
            if (reg_write && (write_reg != 5'd0))
                regs[write_reg] <= write_data;
            regs[0] <= 32'b0;
        end
    end

    // Asynchronous reads
    assign read_data1 = regs[read_reg1];
    assign read_data2 = regs[read_reg2];
endmodule

// Simple wrapper to match mips_cpu port naming
module reg_file (
    input  wire        clk,
    input  wire        rst,
    input  wire        we,
    input  wire [4:0]  ra1,
    input  wire [4:0]  ra2,
    input  wire [4:0]  wa,
    input  wire [31:0] wd,
    output wire [31:0] rd1,
    output wire [31:0] rd2
);
    register_file rf_impl (
        .clk(clk),
        .reset(rst),
        .reg_write(we),
        .read_reg1(ra1),
        .read_reg2(ra2),
        .write_reg(wa),
        .write_data(wd),
        .read_data1(rd1),
        .read_data2(rd2)
    );
endmodule


// ------------------------------------------------------------
// 6) Immediate extender (sign / zero)
// ------------------------------------------------------------
module imm_extender (
    input  wire [15:0] imm,
    input  wire        sign_ext, // 1: sign-extend, 0: zero-extend
    output wire [31:0] imm_ext
);
    assign imm_ext = sign_ext ? {{16{imm[15]}}, imm}
                              : {16'b0, imm};
endmodule


// ------------------------------------------------------------
// 7) Simple 32-bit adder module (for PC and branches)
// ------------------------------------------------------------
module add32 (
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] y
);
    assign y = a + b;
endmodule


// ------------------------------------------------------------
// 8) Main Control Unit
// ------------------------------------------------------------
module control_unit (
    input  wire [5:0] op,
    input  wire [5:0] funct,
    input  wire [4:0] rt,
    output wire       reg_dst, alu_src, mem_to_reg, reg_write,
    output wire       mem_read, mem_write, branch, jump, link, jr,
    output wire [2:0] branch_type,
    output wire [3:0] alu_op
);
    // Opcode decodes
    wire r_type = (op == 6'b000000);
    wire lw     = (op == 6'b100011);
    wire sw     = (op == 6'b101011);
    wire addi   = (op == 6'b001000);
    wire addiu  = (op == 6'b001001);
    wire slti   = (op == 6'b001010);
    wire sltiu  = (op == 6'b001011);
    wire andi   = (op == 6'b001100);
    wire ori    = (op == 6'b001101);
    wire xori   = (op == 6'b001110);
    wire lui    = (op == 6'b001111);
    wire beq    = (op == 6'b000100);
    wire bne    = (op == 6'b000101);
    wire blez   = (op == 6'b000110);
    wire bgtz   = (op == 6'b000111);
    wire j      = (op == 6'b000010);
    wire jal    = (op == 6'b000011);
    wire bltz_gez = (op == 6'b000001);

    // JR / JALR and link
    wire is_jr   = r_type & (funct == 6'b001000);
    wire is_jalr = r_type & (funct == 6'b001001);

    assign jr   = is_jr | is_jalr;
    assign link = jal | is_jalr;

    // Basic control signals
    assign reg_dst    = r_type & ~jr;
    assign alu_src    = lw | sw | addi | addiu | slti | sltiu | andi | ori | xori | lui;
    assign mem_to_reg = lw;
    // JALR must write (PC+4) to rd; JR must not write
    assign reg_write  = (r_type & ~is_jr) | lw | addi | addiu | slti | sltiu
                        | andi | ori | xori | lui | jal;
    assign mem_read   = lw;
    assign mem_write  = sw;
    assign jump       = j | jal | jr;
    assign branch     = beq | bne | blez | bgtz | bltz_gez;

    // branch_type encoding
    assign branch_type = beq  ? 3'b000 :
                         bne  ? 3'b001 :
                         (bltz_gez && rt == 5'b00000) ? 3'b010 : // bltz
                         (bltz_gez && rt == 5'b00001) ? 3'b011 : // bgez
                         blez ? 3'b100 :
                         bgtz ? 3'b101 : 3'b000;

    // alu_op: 0000:Add, 0001:ANDI, 0101:ORI, 0111:XORI,
    //         0010:R-type, 0011:SLTI, 0100:SLTIU, 0110:Sub, 1111:LUI
    assign alu_op = r_type ? 4'b0010 :
                    (beq | bne | blez | bgtz | bltz_gez) ? 4'b0110 :
                    andi  ? 4'b0001 :
                    ori   ? 4'b0101 :
                    xori  ? 4'b0111 :
                    slti  ? 4'b0011 :
                    sltiu ? 4'b0100 :
                    lui   ? 4'b1111 : 4'b0000;
endmodule


// ------------------------------------------------------------
// 9) ALU Control
// ------------------------------------------------------------
module alu_control (
    input  wire [3:0] alu_op,
    input  wire [5:0] funct,
    output reg  [4:0] alu_sel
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

            4'b0010: begin // R-type
                case (funct)
                    6'b100000: alu_sel = 5'b00010; // ADD
                    6'b100010: alu_sel = 5'b00110; // SUB
                    6'b100100: alu_sel = 5'b00000; // AND
                    6'b100101: alu_sel = 5'b00001; // OR
                    6'b100110: alu_sel = 5'b00011; // XOR
                    6'b100111: alu_sel = 5'b00100; // NOR
                    6'b101010: alu_sel = 5'b00111; // SLT
                    6'b101011: alu_sel = 5'b01000; // SLTU
                    6'b000000,
                    6'b000100: alu_sel = 5'b10000; // SLL/SLLV
                    6'b000010,
                    6'b000110: alu_sel = 5'b10001; // SRL/SRLV
                    6'b000011,
                    6'b000111: alu_sel = 5'b10010; // SRA/SRAV
                    default:   alu_sel = 5'b00010;
                endcase
            end
            default: alu_sel = 5'b00010;
        endcase
    end
endmodule


// ------------------------------------------------------------
// 10) ALU
// ------------------------------------------------------------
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

    assign y           = result;
    assign zero        = (result == 32'b0);
    assign lt_signed   = ($signed(a) < $signed(b));
    assign lt_unsigned = (a < b);

    always @(*) begin
        case (sel)
            5'b00000: result = a & b;                      // AND
            5'b00001: result = a | b;                      // OR
            5'b00010: result = a + b;                      // ADD
            5'b00011: result = a ^ b;                      // XOR
            5'b00100: result = ~(a | b);                   // NOR
            5'b00110: result = a - b;                      // SUB
            5'b00111: result = lt_signed   ? 32'd1 : 32'd0;// SLT
            5'b01000: result = lt_unsigned ? 32'd1 : 32'd0;// SLTU
            5'b01111: result = {b[15:0], 16'b0};           // LUI
            5'b10000: result = b << shamt;                 // SLL / SLLV
            5'b10001: result = b >> shamt;                 // SRL / SRLV
            5'b10010: result = $signed(b) >>> shamt;       // SRA / SRAV
            default:  result = 32'b0;
        endcase
    end
endmodule


// ------------------------------------------------------------
// 11) Optional shifter module (if you want separate shifter)
// ------------------------------------------------------------
module shifter (
    input  wire [31:0] a,
    input  wire [4:0]  shamt,
    input  wire [1:0]  mode,   // 00 SLL, 01 SRL, 10 SRA
    output wire [31:0] y
);
    assign y =
        (mode == 2'b00) ? (a << shamt) :
        (mode == 2'b01) ? (a >> shamt) :
        (mode == 2'b10) ? ($signed(a) >>> shamt) :
        a;
endmodule


// ------------------------------------------------------------
// 12) Simple bit-wise 32-bit operators (optional)
// ------------------------------------------------------------
module and_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] y
);
    assign y = a & b;
endmodule

module or_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] y
);
    assign y = a | b;
endmodule

module xor_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] y
);
    assign y = a ^ b;
endmodule

module not_32bit(
    input  wire [31:0] a,
    output wire [31:0] y
);
    assign y = ~a;
endmodule


// ------------------------------------------------------------
// 13) 32-bit comparator module (signed) - optional
// ------------------------------------------------------------
module slt_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] y
);
    wire lt_signed;
    assign lt_signed = ($signed(a) < $signed(b));
    assign y = lt_signed ? 32'd1 : 32'd0;
endmodule


// ------------------------------------------------------------
// 14) (Optional) Arithmetic helper modules
// ------------------------------------------------------------
module adder_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] sum,
    output wire        carry_out
);
    assign {carry_out, sum} = a + b;
endmodule

module subtractor_32bit(
    input  wire [31:0] a,
    input  wire [31:0] b,
    output wire [31:0] difference,
    output wire        borrow_out
);
    // carry_out of a - b encodes "no borrow"
    assign {borrow_out, difference} = a - b;
endmodule


// ------------------------------------------------------------
// 15) Generic muxes (if you want to reuse them elsewhere)
// ------------------------------------------------------------
module mux2to1_1bit(
    input  wire in0,
    input  wire in1,
    input  wire sel,
    output wire out
);
    assign out = sel ? in1 : in0;
endmodule

module mux2to1_5bit(
    input  wire [4:0] input0,
    input  wire [4:0] input1,
    input  wire       select,
    output wire [4:0] out
);
    assign out = select ? input1 : input0;
endmodule

module mux2to1_6bit(
    input  wire [5:0] input0,
    input  wire [5:0] input1,
    input  wire       select,
    output wire [5:0] out
);
    assign out = select ? input1 : input0;
endmodule

module mux2to1_32bit(
    input  wire [31:0] input0,
    input  wire [31:0] input1,
    input  wire        select,
    output wire [31:0] out
);
    assign out = select ? input1 : input0;
endmodule

module mux6to1_32bit(
    input  wire [31:0] in0,
    input  wire [31:0] in1,
    input  wire [31:0] in2,
    input  wire [31:0] in3,
    input  wire [31:0] in4,
    input  wire [31:0] in5,
    input  wire [3:0]  select,
    output wire [31:0] out
);
    assign out =
        (select == 4'b0000) ? in0 :
        (select == 4'b0001) ? in1 :
        (select == 4'b0010) ? in2 :
        (select == 4'b0011) ? in3 :
        (select == 4'b0110) ? in4 :
        (select == 4'b0111) ? in5 :
        32'b0;
endmodule