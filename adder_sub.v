module adder_subtractor(
input [15:0] A,
input [15:0] B,
input sub,  
output [15:0] Y,
output carry
);

wire [15:0] temp;

assign temp=sub? (A-B):(A+B);
assign Y=temp[15:0];
assign carry=temp[16];

endmodule
