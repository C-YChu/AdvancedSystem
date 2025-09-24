module counter(clk,rst,up,dout);

input rst;
input up;
input clk;
output reg [4:0] dout;
reg en;


always @(posedge clk) begin
if (rst == 0) begin
  dout <= 5'd0;
  en <= 1'b0;
end 
else begin
    if (up == 1'b1) begin
      if(rst == 1'b1)begin
        en <=1'b1;
      end
      
    end
 else if (en == 1'b1) begin
   dout <= dout+1;
end
    if (dout == 5'd28) begin
        en <= 1'b0;
        dout <= 5'b0;
     end
  end

end
endmodule



