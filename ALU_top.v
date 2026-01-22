module ALU_top(
    input [15:0] A,
    input [15:0] B,
    output reg [15:0] Y,
    output reg carry,
    input [3:0] opcode
);
wire [15:0] shift_y;
wire [15:0] logic_y;
wire [15:0] adder_sub_y;
wire adder_sub_carry;

shift_unit U_shift(
    .A(A),
    .dir(opcode[0]),
    .Y(shift_y)
);

logic_unit U_logic(
    .A(A),
    .B(B),
    .sel(opcode[1:0]),
    .Y(logic_y)
);

adder_subtractor U_add_sub(
    .A(A),
    .B(B),
    .sub(opcode[0]),
    .Y(adder_sub_y),
    .carry(adder_sub_carry)
);

 always @(*) begin
  carry=1'b0;
  case(opcode)
   
   4'b0000,
   4'b0001,
   4'b0010,
   4'b0011: begin
             Y=logic_y;
            end
   4'b0100: begin
             Y=adder_sub_y;
             carry=adder_sub_carry;
           end
   4'b0101: begin
             Y=adder_sub_y;
             carry=adder_sub_carry;
            end
   4'b0110:Y=shift_y;
   4'b0111:Y=shift_y;
   default: begin
             Y=16'b0;
             carry=1'b0;
            end
  endcase
 end
endmodule

