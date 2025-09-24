module MACA1 (clk, rst,a1,a2,a3,a4,sumA);

input signed [7:0] a1,a2,a3,a4;
wire signed [7:0] c1,c2,c3,c4;

output reg [20:0]sumA;
input clk;
input rst;

reg signed [7:0] A1,A2,A3,A4;

wire [20:0] tempA,tempB,tempC,tempD;


always @(posedge clk)begin

A1 <= a1;
A2 <= a2;
A3 <= a3;
A4 <= a4;

end

assign c1=-20;
assign c2=30;
assign c3=-10;
assign c4=10;

//store ss(.A1(A1),.A2(A2),.A3(A3),.A4(A4),.a1(a1),.a2(a2),.a3(a3),.a4(a4));
MUL mm (.dout(tempA),.clk(clk), .rst_up(rst),.a(a1),.c(c1));
//Acc ad (.dout(tempA),.clk(clk),.tempC(tempC),.sum(sum));
MUL mm1 (.dout(tempB),.clk(clk), .rst_up(rst),.a(a2),.c(c2));
MUL mm2 (.dout(tempC),.clk(clk), .rst_up(rst),.a(a3),.c(c3));
MUL mm3 (.dout(tempD),.clk(clk), .rst_up(rst),.a(a4),.c(c4));

always @(posedge clk) begin
        if (rst)
            sumA <= 1'b0;
        else
            sumA <= tempA + tempB + tempC + tempD;
    end


endmodule
module MACA2 (clk, rst,a1,a2,a3,a4,sumA);

input signed [7:0] a1,a2,a3,a4;
wire signed [7:0] c5,c6,c7,c8;

output reg [20:0]sumA;
input clk;
input rst;

reg signed [7:0] A1,A2,A3,A4;

wire [20:0] tempA,tempB,tempC,tempD;


always @(posedge clk)begin

A1 <= a1;
A2 <= a2;
A3 <= a3;
A4 <= a4;

end

assign c5=-20;
assign c6=30;
assign c7=-10;
assign c8=10;

//store ss(.A1(A1),.A2(A2),.A3(A3),.A4(A4),.a1(a1),.a2(a2),.a3(a3),.a4(a4));
MUL mm (.dout(tempA),.clk(clk), .rst_up(rst),.a(a1),.c(c5));
//Acc ad (.dout(tempA),.clk(clk),.tempC(tempC),.sum(sum));
MUL mm1 (.dout(tempB),.clk(clk), .rst_up(rst),.a(a2),.c(c6));
MUL mm2 (.dout(tempC),.clk(clk), .rst_up(rst),.a(a3),.c(c7));
MUL mm3 (.dout(tempD),.clk(clk), .rst_up(rst),.a(a4),.c(c8));

always @(posedge clk) begin
        if (rst)
            sumA <= 1'b0;
        else
            sumA <= tempA + tempB + tempC + tempD;
    end


endmodule
module MACA3 (clk, rst,a1,a2,a3,a4,sumA);

input signed [7:0] a1,a2,a3,a4;
wire signed [7:0] c9,c10,c11,c12;

output reg [20:0]sumA;
input clk;
input rst;

reg signed [7:0] A1,A2,A3,A4;

wire [20:0] tempA,tempB,tempC,tempD;


always @(posedge clk)begin

A1 <= a1;
A2 <= a2;
A3 <= a3;
A4 <= a4;

end

assign c9=-20;
assign c10=30;
assign c11=-10;
assign c12=10;

//store ss(.A1(A1),.A2(A2),.A3(A3),.A4(A4),.a1(a1),.a2(a2),.a3(a3),.a4(a4));
MUL mm (.dout(tempA),.clk(clk), .rst_up(rst),.a(a1),.c(c9));
//Acc ad (.dout(tempA),.clk(clk),.tempC(tempC),.sum(sum));
MUL mm1 (.dout(tempB),.clk(clk), .rst_up(rst),.a(a2),.c(c10));
MUL mm2 (.dout(tempC),.clk(clk), .rst_up(rst),.a(a3),.c(c11));
MUL mm3 (.dout(tempD),.clk(clk), .rst_up(rst),.a(a4),.c(c12));

always @(posedge clk) begin
        if (rst)
            sumA <= 1'b0;
        else
            sumA <= tempA + tempB + tempC + tempD;
    end


endmodule
module MACA4 (clk, rst,a1,a2,a3,a4,sumA);

input signed [7:0] a1,a2,a3,a4;
wire signed [7:0] c13,c14,c15,c16;

output reg [20:0]sumA;
input clk;
input rst;

reg signed [7:0] A1,A2,A3,A4;

wire [20:0] tempA,tempB,tempC,tempD;


always @(posedge clk)begin

A1 <= a1;
A2 <= a2;
A3 <= a3;
A4 <= a4;

end

assign c13=-20;
assign c14=30;
assign c15=-10;
assign c16=10;

//store ss(.A1(A1),.A2(A2),.A3(A3),.A4(A4),.a1(a1),.a2(a2),.a3(a3),.a4(a4));
MUL mm (.dout(tempA),.clk(clk), .rst_up(rst),.a(a1),.c(c13));
//Acc ad (.dout(tempA),.clk(clk),.tempC(tempC),.sum(sum));
MUL mm1 (.dout(tempB),.clk(clk), .rst_up(rst),.a(a2),.c(c14));
MUL mm2 (.dout(tempC),.clk(clk), .rst_up(rst),.a(a3),.c(c15));
MUL mm3 (.dout(tempD),.clk(clk), .rst_up(rst),.a(a4),.c(c16));

always @(posedge clk) begin
        if (rst)
            sumA <= 1'b0;
        else
            sumA <= tempA + tempB + tempC + tempD;
    end


endmodule

module MUL (dout,clk, rst_up,a,c);


input signed [7:0] a;
input signed [7:0] c;
input clk;
input rst_up;

output reg [20:0] dout;


always @(posedge clk)begin

if(rst_up) begin

dout <= 8'b0;
end
else begin
dout <= a * c;

end
end

endmodule



module Acc (dout,clk,tempA,tempB,tempC,tempD,rst);


input signed [20:0] tempA;
input signed [20:0] tempB;
input signed [20:0] tempC;
input signed [20:0] tempD;

input clk,rst;

output reg [40:0] dout;


always @(posedge clk)begin

 	if (rst)
            dout <= 0;
        else 
	    dout <= tempA+tempB+tempC+tempD;

end


endmodule

module top(a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,out1,out2,out3,out4,clk,rst,data_valid);

input signed [7:0]a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19;
output reg[40:0]out1,out2,out3,out4;
input clk,rst;
wire signed [20:0]sumA,sumB,sumC,sumD,sumE,sumF,sumG,sumH,sumI,sumJ,sumK,sumL,sumM,sumN,sumO,sumP;
wire [40:0]temp1,temp2,temp3,temp4;
input data_valid;


MACA1 mac(.clk(clk), .rst(rst),.a1(a0),.a2(a1),.a3(a2),.a4(a3),.sumA(sumA));
MACA2 mac2(.clk(clk), .rst(rst),.a1(a4),.a2(a5),.a3(a6),.a4(a7),.sumA(sumB));
MACA3 mac3(.clk(clk), .rst(rst),.a1(a8),.a2(a9),.a3(a10),.a4(a11),.sumA(sumC));
MACA4 mac4(.clk(clk), .rst(rst),.a1(a12),.a2(a13),.a3(a14),.a4(a15),.sumA(sumD));

MACA1 mac5(.clk(clk), .rst(rst),.a1(a1),.a2(a2),.a3(a3),.a4(a4),.sumA(sumE));
MACA2 mac6(.clk(clk), .rst(rst),.a1(a5),.a2(a6),.a3(a7),.a4(a8),.sumA(sumF));
MACA3 mac7(.clk(clk), .rst(rst),.a1(a9),.a2(a10),.a3(a11),.a4(a12),.sumA(sumG));
MACA4 mac8(.clk(clk), .rst(rst),.a1(a13),.a2(a14),.a3(a15),.a4(a16),.sumA(sumH));


MACA1 mac9(.clk(clk), .rst(rst),.a1(a2),.a2(a3),.a3(a4),.a4(a5),.sumA(sumI));
MACA2 mac10(.clk(clk), .rst(rst),.a1(a6),.a2(a7),.a3(a8),.a4(a9),.sumA(sumJ));
MACA3 mac11(.clk(clk), .rst(rst),.a1(a10),.a2(a11),.a3(a12),.a4(a13),.sumA(sumK));
MACA4 mac12(.clk(clk), .rst(rst),.a1(a14),.a2(a15),.a3(a16),.a4(a17),.sumA(sumL));

MACA1 mac13(.clk(clk), .rst(rst),.a1(a6),.a2(a3),.a3(a4),.a4(a5),.sumA(sumM));
MACA2 mac14(.clk(clk), .rst(rst),.a1(a10),.a2(a7),.a3(a8),.a4(a9),.sumA(sumN));
MACA3 mac15(.clk(clk), .rst(rst),.a1(a14),.a2(a11),.a3(a12),.a4(a13),.sumA(sumO));
MACA4 mac16(.clk(clk), .rst(rst),.a1(a18),.a2(a15),.a3(a16),.a4(a17),.sumA(sumP));

Acc ac1(.dout(temp1),.clk(clk),.tempA(sumA),.tempB(sumB),.tempC(sumC),.tempD(sumD),.rst(rst));
Acc ac2(.dout(temp2),.clk(clk),.tempA(sumE),.tempB(sumF),.tempC(sumG),.tempD(sumH),.rst(rst));
Acc ac3(.dout(temp3),.clk(clk),.tempA(sumI),.tempB(sumJ),.tempC(sumK),.tempD(sumL),.rst(rst));
Acc ac4(.dout(temp4),.clk(clk),.tempA(sumM),.tempB(sumN),.tempC(sumO),.tempD(sumP),.rst(rst));

always@(posedge clk)begin

if (data_valid) begin
out1 <= temp1;
out2 <= temp2;
out3 <= temp3;
out4 <= temp4;



end


end
 

endmodule
