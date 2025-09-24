module serial_mac (
    input clk,
    input rst,
    input [4:0] count,
    input signed [7:0] A,
    input signed[7:0] C,
    output reg  [15:0] result,
    output reg  [19:0] resultfull,
    output reg done
);
    reg signed [19:0] accumulator;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            accumulator <= 20'd0;
            result <= 16'd0;
	    
            done <= 0;
        end else begin
            if (count >= 5'd3 && count <= 5'd18) begin
                accumulator <= accumulator + A * C;
            end
            if (count == 5'd22) begin
   	       resultfull <= accumulator ;
               result <= $signed (accumulator[19:4]); // 去掉 LSB 4 位，保留高 16 bits
               done <= 1;
            end 
	    else begin
              done <= 0;
            end
        end
    end
endmodule
