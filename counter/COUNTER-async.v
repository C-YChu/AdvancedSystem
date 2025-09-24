module Counter(clk,rst,up,dout);

input rst;
input up;
input clk;
output reg [4:0] dout;
reg en;


always @(posedge clk or negedge rst)begin
if (rst == 1'b0) begin
  dout <= 5'd0;
end
else if(up == 1'b1) begin
  dout <=5'd0;
end

else if (dout == 5'd28) begin 
  dout <= 5'd0;
end 
else if (en == 1'b1) begin
  dout <= dout + 1'd1;
end


else begin
  dout <=5'd0;
end
end

always @(posedge clk or negedge rst) begin
if (rst == 1'b0) begin
  en <= 1'b0;
end
else if(up == 1'b1) begin
  en <=1'b1;
end
else if (dout == 5'd28) begin
 en <= 1'b0;
end
else begin
  en <= en;
end
end


endmodule




