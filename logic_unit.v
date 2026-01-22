module logic_unit(
    input [15:0] A,
    input [15:0] B,
    output reg [15:0] Y,
    input [1:0] sel
);
  always @(*) begin
    case(sel) 
      2'b00:Y=A&B;
      2'b01:Y=A|B;
      2'b10:Y=A^B;
      2'b11:Y= ~A;
      default : Y = 16'b0;
    endcase
  end
endmodule
