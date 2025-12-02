// testbench.v
module testbench;
    reg clk;
    reg reset;
    reg [31:0] instruction;
    wire [31:0] alu_result;
    wire [31:0] write_data;

    // DUT
    mips_single_cycle_datapath uut(
        .clk        (clk),
        .reset      (reset),
        .instruction(instruction),
        .alu_result (alu_result),
        .write_data (write_data)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end

    // Test sequence
    initial begin
        // Reset
        reset = 1;
        instruction = 32'h00000000;
        #12;   // bir iki clock bekle
        reset = 0;

        // Test 1: addi $1, $0, 10 (R1 = 10)
        // opcode=001000, rs=00000, rt=00001, imm=0000000000001010
        instruction = 32'b001000_00000_00001_0000000000001010;
        #10;
        $display("ADDI1: R1 should be 10, write_data = %d, alu_result = %d", write_data, alu_result);

        // Test 2: addi $2, $0, 20 (R2 = 20)
        instruction = 32'b001000_00000_00010_0000000000010100;
        #10;
        $display("ADDI2: R2 should be 20, write_data = %d, alu_result = %d", write_data, alu_result);

        // Test 3: add $3, $1, $2 (R3 = R1 + R2 = 30)
        // opcode=000000, rs=00001, rt=00010, rd=00011, shamt=00000, funct=100000
        instruction = 32'b000000_00001_00010_00011_00000_100000;
        #10;
        $display("ADD:  R3 should be 30, write_data = %d, alu_result = %d", write_data, alu_result);

        // Test 4: sub $4, $2, $1 (R4 = R2 - R1 = 10)
        instruction = 32'b000000_00010_00001_00100_00000_100010;
        #10;
        $display("SUB:  R4 should be 10, write_data = %d, alu_result = %d", write_data, alu_result);

        // Test 5: and $5, $1, $2 (R5 = R1 & R2)
        instruction = 32'b000000_00001_00010_00101_00000_100100;
        #10;
        $display("AND:  R5 = %d (hex %h)", write_data, write_data);

        // Test 6: ori $6, $5, 5 (R6 = R5 | 5)
        instruction = 32'b001101_00101_00110_0000000000000101;
        #10;
        $display("ORI:  R6 = %d (hex %h)", write_data, write_data);

        $finish;
    end
endmodule
