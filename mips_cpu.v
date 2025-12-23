// mips_cpu.v - Integrated Single-Cycle MIPS Processor [cite: 58-59]
module mips_cpu (
    input wire clk,
    input wire rst,               // Active-high synchronous reset [cite: 23, 63]
    output wire [31:0] dbg_pc,    // Debug output for PC [cite: 66]
    output wire [31:0] dbg_instr  // Debug output for Instruction [cite: 67]
);

    // --- 1. Instruction Fetch (IF) ---
    wire [31:0] pc, pc_next, pc_plus_4, instr;
    assign dbg_pc = pc;           // [cite: 66]
    assign dbg_instr = instr;     // [cite: 67]

    pc_reg pc_u (.clk(clk), .rst(rst), .pc_next(pc_next), .pc(pc)); // [cite: 164-174]
    add32  pc_a (.a(pc), .b(32'd4), .y(pc_plus_4)); // PC+4 adder [cite: 41, 227-236]
    imem   i_m  (.addr(pc), .instr(instr)); // Instruction Memory [cite: 200-205]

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

    wire reg_dst, alu_src, mem_to_reg, reg_write, mem_read, mem_write, branch, jump, link, jr;
    wire [2:0] branch_type;
    wire [3:0] alu_op;
    wire [4:0] alu_sel;

    control_unit cu (
        .op(op), .funct(funct), .rt(rt),
        .reg_dst(reg_dst), .alu_src(alu_src), .mem_to_reg(mem_to_reg),
        .reg_write(reg_write), .mem_read(mem_read), .mem_write(mem_write),
        .branch(branch), .branch_type(branch_type), .jump(jump), .link(link), .jr(jr),
        .alu_op(alu_op)
    ); // [cite: 72-109]

    alu_control ac (.alu_op(alu_op), .funct(funct), .alu_sel(alu_sel)); // [cite: 111-120]

    // Register File wiring [cite: 175-199]
    wire [4:0]  write_reg;
    wire [31:0] write_data, rd1, rd2;
    // JAL writes to $31, JALR writes to rd
    assign write_reg = link
                       ? (is_jalr ? rd : 5'd31)
                       : (reg_dst ? rd : rt); // Selection logic [cite: 239-240]

    reg_file rf (
        .clk(clk), .rst(rst), .we(reg_write),
        .ra1(rs), .ra2(rt), .wa(write_reg), .wd(write_data),
        .rd1(rd1), .rd2(rd2)
    ); 

    // --- 3. Execute (EX) ---
    wire [31:0] imm_ext, alu_b, alu_y;
    wire zero, lt_s, lt_u;

    // Extender Logic: andi, ori, xori (op 0Ch, 0Dh, 0Eh) use Zero Extension 
    wire use_sign_ext = !(op == 6'b001100 || op == 6'b001101 || op == 6'b001110);
    imm_extender ext (.imm(imm), .sign_ext(use_sign_ext), .imm_ext(imm_ext)); 
    
    // ALUSrc Mux and Variable Shift logic 
    // For compare-vs-zero branches (bltz/bgez/blez/bgtz), use B = 0 so ALU compares rs vs 0
    wire is_cmp_zero_branch = (op == 6'b000001) | (op == 6'b000110) | (op == 6'b000111);
    assign alu_b = is_cmp_zero_branch ? 32'b0 :
                   (alu_src ? imm_ext : rd2);

    // For *v shift instructions, use rs value as shift amount; otherwise use shamt field
    wire [4:0] final_shamt = (r_type && (funct[5:3] == 3'b000 && funct[2] == 1'b1)) ? rd1[4:0] : shamt; 

    alu main_alu (
        .a(rd1), .b(alu_b), .shamt(final_shamt), .sel(alu_sel),
        .y(alu_y), .zero(zero), .lt_signed(lt_s), .lt_unsigned(lt_u)
    ); // [cite: 122-141]

    // --- 4. Memory & Writeback (MEM/WB) ---
    wire [31:0] mem_rd;
    dmem data_mem (
        .clk(clk), .mem_read(mem_read), .mem_write(mem_write),
        .addr(alu_y), .wd(rd2), .rd(mem_rd)
    ); // [cite: 207-225]

    // Write-back Muxing (includes Link address for jal/jalr) [cite: 239]
    assign write_data = link ? pc_plus_4 : (mem_to_reg ? mem_rd : alu_y);

    // --- 5. Next PC Logic [cite: 238] ---
    wire branch_taken = branch & (
        (branch_type == 3'b000 && zero)    ? 1'b1 : // beq
        (branch_type == 3'b001 && !zero)   ? 1'b1 : // bne
        (branch_type == 3'b010 && lt_s)    ? 1'b1 : // bltz
        (branch_type == 3'b011 && !lt_s)   ? 1'b1 : // bgez
        (branch_type == 3'b100 && (zero | lt_s))  ? 1'b1 : // blez
        (branch_type == 3'b101 && (!zero & !lt_s))? 1'b1 : // bgtz
        1'b0
    );

    wire [31:0] branch_target, jump_target;
    add32 br_add (.a(pc_plus_4), .b({imm_ext[29:0], 2'b00}), .y(branch_target)); // [cite: 47]
    assign jump_target = {pc_plus_4[31:28], instr[25:0], 2'b00}; // [cite: 48]

    assign pc_next = jr   ? rd1 : 
                     jump ? jump_target : 
                     branch_taken ? branch_target : 
                     pc_plus_4; // [cite: 238]

endmodule