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