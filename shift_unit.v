module shift_unit(
    input [15:0] A,
    input dir,
    output reg [15:0] Y
);

always @(*) begin
 case(dir)
 default: Y=16'b0;
 
  1'b0: Y=A<<1;
        
  1'b1:Y=A>>1;
 
 endcase
end


endmodule
