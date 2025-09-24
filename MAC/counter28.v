module counter28 (
    input clk,
    input rst,
    output reg unsigned [4:0] count
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            count <= 5'd0;
        else
            count <= count + 5'd1;
    end
endmodule
