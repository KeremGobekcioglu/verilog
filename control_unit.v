module control_unit (
    input  wire [5:0] op,
    input  wire [5:0] funct,
    input  wire [4:0] rt,
    output wire       reg_dst, alu_src, mem_to_reg, reg_write,
    output wire       mem_read, mem_write, branch, jump, link, jr,
    output wire [2:0] branch_type,
    output wire [3:0] alu_op
);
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

    // JR / JALR and link
    wire is_jr   = r_type & (funct == 6'b001000);
    wire is_jalr = r_type & (funct == 6'b001001);

    assign jr   = is_jr | is_jalr;
    assign link = jal | is_jalr;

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
                         (bltz_gez && rt == 5'b00000) ? 3'b010 :
                         (bltz_gez && rt == 5'b00001) ? 3'b011 :
                         blez ? 3'b100 :
                         bgtz ? 3'b101 : 3'b000;

    // Uniquely identified alu_op patterns
    assign alu_op = r_type ? 4'b0010 :
                    (beq | bne | blez | bgtz | bltz_gez) ? 4'b0110 :
                    andi  ? 4'b0001 :
                    ori   ? 4'b0101 :
                    xori  ? 4'b0111 :
                    slti  ? 4'b0011 :
                    sltiu ? 4'b0100 :
                    lui   ? 4'b1111 : 4'b0000;
endmodule