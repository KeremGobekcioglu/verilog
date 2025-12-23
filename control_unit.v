module control_unit (
    input  wire [5:0] op,
    input  wire [5:0] funct,
    input  wire [4:0] rt,
    output wire       reg_dst, alu_src, mem_to_reg, reg_write,
    output wire       mem_read, mem_write, branch, jump, link, jr,
    output wire [2:0] branch_type,
    output wire [3:0] alu_op
);

    // ========================================================================
    // CONTROL SIGNAL DEFINITIONS:
    // ========================================================================
    // reg_dst:     Selects destination register (1=rd for R-type, 0=rt for I-type)
    // alu_src:     Selects ALU second input (1=immediate, 0=register rt)
    // mem_to_reg:  Selects write-back source (1=memory data, 0=ALU result)
    // reg_write:   Enables register file write (1=write, 0=no write)
    // mem_read:    Enables data memory read (1=read for lw, 0=no read)
    // mem_write:   Enables data memory write (1=write for sw, 0=no write)
    // branch:      Indicates branch instruction (1=branch, 0=not branch)
    // jump:        Indicates jump instruction (1=jump, 0=not jump)
    // link:        Save PC+4 to register (1=save for jal/jalr, 0=no save)
    // jr:          Jump to register address (1=jr/jalr, 0=normal PC logic)
    // branch_type: Encodes branch condition type (beq, bne, bltz, bgez, blez, bgtz)
    // alu_op:      High-level ALU operation code (sent to alu_control for final decode)
    // ========================================================================

    // Opcode Decodes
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

    // ========================================================================
    // JR / JALR DETECTION:
    // ========================================================================
    // Both jr and jalr are R-type instructions (op=000000) distinguished by funct
    // jr:   funct = 001000 -> Jump to address in register, no link
    // jalr: funct = 001001 -> Jump to address in register, save PC+4 to rd
    // ========================================================================
    wire is_jr   = r_type & (funct == 6'b001000);  // Detect jr instruction
    wire is_jalr = r_type & (funct == 6'b001001);  // Detect jalr instruction

    // jr signal: Set to 1 for both jr and jalr (both use register for PC)
    //            Used in PC selection mux to choose register value as next PC
    assign jr   = is_jr | is_jalr;
    
    // link signal: Set to 1 for jal and jalr (both save PC+4 to register)
    //              Used in write-back mux to select PC+4 as write data
    //              jal saves to $31, jalr saves to rd
    assign link = jal | is_jalr;

    // ========================================================================
    // MAIN CONTROL SIGNAL ASSIGNMENTS:
    // ========================================================================
    
    // reg_dst: Controls destination register selection mux
    //          1 = Write to rd (R-type instructions: add, sub, and, or, etc.)
    //          0 = Write to rt (I-type instructions: addi, andi, lw, sw, etc.)
    //          Exception: jr doesn't write, so we exclude it with ~jr
    assign reg_dst    = r_type & ~jr;
    
    // alu_src: Controls ALU second input mux
    //          1 = Use immediate (sign/zero extended) - for I-type, lw, sw
    //          0 = Use register rt value - for R-type instructions
    //          All I-type arithmetic/logical and memory instructions need immediate
    assign alu_src    = lw | sw | addi | addiu | slti | sltiu | andi | ori | xori | lui;
    
    // mem_to_reg: Controls write-back data source mux
    //             1 = Write memory data (only for lw - load word)
    //             0 = Write ALU result (for all other instructions that write registers)
    assign mem_to_reg = lw;
    
    // reg_write: Enables register file write
    //            1 = Write to register file
    //            0 = Don't write (sw, branches, j, jr don't write)
    //            R-type writes EXCEPT jr (which doesn't write)
    //            I-type arithmetic/logical all write
    //            lw writes (memory data)
    //            jal writes (PC+4 to $31)
    //            jalr writes (PC+4 to rd) - handled via link signal
    assign reg_write  = (r_type & ~is_jr) | lw | addi | addiu | slti | sltiu
                        | andi | ori | xori | lui | jal;
    
    // mem_read: Enables data memory read
    //           1 = Read from memory (only for lw)
    //           0 = Don't read
    assign mem_read   = lw;
    
    // mem_write: Enables data memory write
    //            1 = Write to memory (only for sw)
    //            0 = Don't write
    assign mem_write  = sw;
    
    // jump: Indicates jump instruction (used in PC selection)
    //       1 = Jump instruction (j, jal, jr, jalr)
    //       0 = Not a jump
    //       Note: jr is included because it's a jump (to register)
    assign jump       = j | jal | jr;
    
    // branch: Indicates branch instruction (used with branch condition logic)
    //         1 = Branch instruction (beq, bne, bltz, bgez, blez, bgtz)
    //         0 = Not a branch
    //         Note: This doesn't mean branch is taken, just that it's a branch inst
    assign branch     = beq | bne | blez | bgtz | bltz_gez;

    // ========================================================================
    // BRANCH TYPE ENCODING:
    // ========================================================================
    // Encodes which type of branch condition to check
    // Used with ALU flags (zero, lt_signed) to determine if branch is taken
    // 000 = beq  (branch if equal: zero == 1)
    // 001 = bne  (branch if not equal: zero == 0)
    // 010 = bltz (branch if less than zero: rt==0 && lt_signed == 1)
    // 011 = bgez (branch if greater/equal zero: rt==1 && lt_signed == 0)
    // 100 = blez (branch if less/equal zero: zero==1 OR lt_signed==1)
    // 101 = bgtz (branch if greater than zero: zero==0 AND lt_signed==0)
    // Note: bltz and bgez share opcode 000001, distinguished by rt field
    // ========================================================================
    assign branch_type = beq  ? 3'b000 :
                         bne  ? 3'b001 :
                         (bltz_gez && rt == 5'b00000) ? 3'b010 :  // bltz
                         (bltz_gez && rt == 5'b00001) ? 3'b011 :  // bgez
                         blez ? 3'b100 :
                         bgtz ? 3'b101 : 3'b000;

    // ========================================================================
    // ALU OPERATION CODE (alu_op):
    // ========================================================================
    // High-level ALU operation code sent to alu_control module
    // alu_control uses this + funct field to generate final alu_sel
    // 0000 = ADD (default for lw, sw, addi, addiu)
    // 0001 = ANDI operation
    // 0010 = R-type (needs funct field for final decode)
    // 0011 = SLTI operation
    // 0100 = SLTIU operation
    // 0101 = ORI operation
    // 0110 = SUB (for branch comparisons: beq, bne, etc.)
    // 0111 = XORI operation
    // 1111 = LUI operation
    // ========================================================================
    assign alu_op = r_type ? 4'b0010 :                                    // R-type needs funct decode
                    (beq | bne | blez | bgtz | bltz_gez) ? 4'b0110 :      // Branches use SUB
                    andi  ? 4'b0001 :                                      // ANDI
                    ori   ? 4'b0101 :                                      // ORI
                    xori  ? 4'b0111 :                                      // XORI
                    slti  ? 4'b0011 :                                      // SLTI
                    sltiu ? 4'b0100 :                                      // SLTIU
                    lui   ? 4'b1111 : 4'b0000;                             // LUI, default ADD

    // ========================================================================
    // CONTROL SIGNAL TRUTH TABLE BY INSTRUCTION TYPE:
    // ========================================================================
    //
    // R-TYPE (add, sub, and, or, xor, nor, slt, sltu, sll, srl, sra, etc.)
    // ┌───────────┬─────────┬──────────┬─────────────┬────────────┬───────────┬────────────┬─────────┬───────┬───────┬──────┐
    // │ reg_dst   │ alu_src │ mem_to_reg│ reg_write  │ mem_read   │ mem_write │ branch     │ jump    │ link │ jr   │ Notes│
    // ├───────────┼─────────┼───────────┼─────────────┼────────────┼───────────┼────────────┼─────────┼───────┼───────┼──────┤
    // │    1      │    0    │     0     │     1      │     0      │     0     │     0     │    0    │  0   │  0   │ rd   │
    // └───────────┴─────────┴───────────┴─────────────┴────────────┴───────────┴────────────┴─────────┴───────┴───────┴──────┘
    // Exception: jr/jalr: reg_dst=0, reg_write=0 for jr, reg_write=1 for jalr, jump=1, jr=1
    //
    // I-TYPE ARITHMETIC/LOGICAL (addi, addiu, slti, sltiu, andi, ori, xori, lui)
    // ┌───────────┬─────────┬──────────┬─────────────┬────────────┬───────────┬────────────┬─────────┬───────┬───────┬──────┐
    // │ reg_dst   │ alu_src │ mem_to_reg│ reg_write  │ mem_read   │ mem_write │ branch     │ jump    │ link │ jr   │ Notes│
    // ├───────────┼─────────┼───────────┼─────────────┼────────────┼───────────┼────────────┼─────────┼───────┼───────┼──────┤
    // │    0      │    1    │     0     │     1      │     0      │     0     │     0     │    0    │  0   │  0   │ rt   │
    // └───────────┴─────────┴───────────┴─────────────┴────────────┴───────────┴────────────┴─────────┴───────┴───────┴──────┘
    //
    // LOAD WORD (lw)
    // ┌───────────┬─────────┬──────────┬─────────────┬────────────┬───────────┬────────────┬─────────┬───────┬───────┬──────┐
    // │ reg_dst   │ alu_src │ mem_to_reg│ reg_write  │ mem_read   │ mem_write │ branch     │ jump    │ link │ jr   │ Notes│
    // ├───────────┼─────────┼───────────┼─────────────┼────────────┼───────────┼────────────┼─────────┼───────┼───────┼──────┤
    // │    0      │    1    │     1     │     1      │     1      │     0     │     0     │    0    │  0   │  0   │ rt   │
    // └───────────┴─────────┴───────────┴─────────────┴────────────┴───────────┴────────────┴─────────┴───────┴───────┴──────┘
    // Special: Uses ALU to compute address (base + offset), then reads memory
    //
    // STORE WORD (sw)
    // ┌───────────┬─────────┬──────────┬─────────────┬────────────┬───────────┬────────────┬─────────┬───────┬───────┬──────┐
    // │ reg_dst   │ alu_src │ mem_to_reg│ reg_write  │ mem_read   │ mem_write │ branch     │ jump    │ link │ jr   │ Notes│
    // ├───────────┼─────────┼───────────┼─────────────┼────────────┼───────────┼────────────┼─────────┼───────┼───────┼──────┤
    // │    0      │    1    │     0     │     0      │     0      │     1     │     0     │    0    │  0   │  0   │ N/A  │
    // └───────────┴─────────┴───────────┴─────────────┴────────────┴───────────┴────────────┴─────────┴───────┴───────┴──────┘
    // Special: Uses ALU to compute address, writes rt register to memory, NO register write
    //
    // BRANCH INSTRUCTIONS (beq, bne, bltz, bgez, blez, bgtz)
    // ┌───────────┬─────────┬──────────┬─────────────┬────────────┬───────────┬────────────┬─────────┬───────┬───────┬──────┐
    // │ reg_dst   │ alu_src │ mem_to_reg│ reg_write  │ mem_read   │ mem_write │ branch     │ jump    │ link │ jr   │ Notes│
    // ├───────────┼─────────┼───────────┼─────────────┼────────────┼───────────┼────────────┼─────────┼───────┼───────┼──────┤
    // │    0      │    0    │     0     │     0      │     0      │     0     │     1     │    0    │  0   │  0   │ N/A  │
    // └───────────┴─────────┴───────────┴─────────────┴────────────┴───────────┴────────────┴─────────┴───────┴───────┴──────┘
    // Special: Uses ALU to compare registers, branch_type encodes condition type
    //
    // JUMP INSTRUCTIONS (j, jal)
    // ┌───────────┬─────────┬──────────┬─────────────┬────────────┬───────────┬────────────┬─────────┬───────┬───────┬──────┐
    // │ reg_dst   │ alu_src │ mem_to_reg│ reg_write  │ mem_read   │ mem_write │ branch     │ jump    │ link │ jr   │ Notes│
    // ├───────────┼─────────┼───────────┼─────────────┼────────────┼───────────┼────────────┼─────────┼───────┼───────┼──────┤
    // │    0      │    0    │     0     │     0/1    │     0      │     0     │     0     │    1    │ 0/1  │  0   │ $31  │
    // └───────────┴─────────┴───────────┴─────────────┴────────────┴───────────┴────────────┴─────────┴───────┴───────┴──────┘
    // j:  reg_write=0, link=0 (no register write)
    // jal: reg_write=1, link=1 (writes PC+4 to $31)
    //
    // JUMP REGISTER (jr, jalr)
    // ┌───────────┬─────────┬──────────┬─────────────┬────────────┬───────────┬────────────┬─────────┬───────┬───────┬──────┐
    // │ reg_dst   │ alu_src │ mem_to_reg│ reg_write  │ mem_read   │ mem_write │ branch     │ jump    │ link │ jr   │ Notes│
    // ├───────────┼─────────┼───────────┼─────────────┼────────────┼───────────┼────────────┼─────────┼───────┼───────┼──────┤
    // │    0      │    0    │     0     │     0/1    │     0      │     0     │     0     │    1    │ 0/1  │  1   │ rd   │
    // └───────────┴─────────┴───────────┴─────────────┴────────────┴───────────┴────────────┴─────────┴───────┴───────┴──────┘
    // jr:   reg_write=0, link=0, jr=1 (jump to register, no write)
    // jalr: reg_write=1, link=1, jr=1 (jump to register, write PC+4 to rd)
    //
    // ========================================================================

endmodule