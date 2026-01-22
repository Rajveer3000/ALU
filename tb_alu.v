`timescale 1ns/1ps

module tb_alu;

    reg  [15:0] A;
    reg  [15:0] B;
    reg  [3:0]  opcode;
    wire [15:0] Y;
    wire        carry;

    // DUT
    ALU_top uut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .Y(Y),
        .carry(carry)
    );

    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0,tb_alu);

        // Initialize
        A = 16'h0000;
        B = 16'h0000;
        opcode = 4'b0000;

        // -------- LOGIC OPERATIONS --------
        A = 16'h00F0; B = 16'h0F0F;

        opcode = 4'b0000; #10; // AND
        opcode = 4'b0001; #10; // OR
        opcode = 4'b0010; #10; // XOR
        opcode = 4'b0011; #10; // NOT (depends on logic_unit)

        // -------- ADD / SUB --------
        A = 16'd25; B = 16'd10;

        opcode = 4'b0100; #10; // ADD
        opcode = 4'b0101; #10; // SUB

        // -------- SHIFT --------
        A = 16'b0000_0000_0001_1111;

        opcode = 4'b1000; #10; // SHIFT LEFT
        opcode = 4'b1001; #10; // SHIFT RIGHT

        #20;
        $finish;
    end

endmodule
