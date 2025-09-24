
module tb_top_macH;
    reg clk;
    reg rst;
    reg signed [7:0] A [0:31];

    reg signed [7:0]a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19;
    reg data_valid=0;
    wire signed [40:0]out1,out2,out3,out4;
 always #5 clk = ~clk;


//MACAy mm(clk, rst,a1,a2,a3,a4,dout);

top top(a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,out1,out2,out3,out4,clk,rst,data_valid);

//MACAC aa(clk,rst,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,sumAC);

//MACAyc aa(clk, rst,a1,a2,a3,a4,dout);

 integer i;

initial begin
clk=0;
 

rst = 1 ;
#10 rst = 0 ;
 
//initial A[]array
for (i = 1; i < 32; i = i + 1) begin
            A[i-1] = i; // ????????? A[i] = i;
        end
 


for (i = 0; i < 12; i = i + 1) begin
            a0  = A[i];
            a1  = A[i+1];
            a2  = A[i+2];
            a3  = A[i+3];
            a4  = A[i+4];
            a5  = A[i+5];
            a6  = A[i+6];
            a7  = A[i+7];
            a8  = A[i+8];
            a9  = A[i+9];
            a10 = A[i+10];
            a11 = A[i+11];
            a12 = A[i+12];
            a13 = A[i+13];
            a14 = A[i+14];
            a15 = A[i+15];
	    a16 = A[i+16];
            a17 = A[i+17];
            a18 = A[i+18];
            a19 = A[i+19];

#30;
	
            $display("Cycle %0d: out1 = %d out2 = %d out3 = %d out4 = %d", i, out1,out2,out3,out4);

        end


#80
$stop;



end

initial begin

#40 data_valid=1;

#10 data_valid=0;
#110 data_valid=1;

#10 data_valid=0;
#110 data_valid=1;

#10 data_valid=0;

#110 data_valid=1;

#10 data_valid=0;

end
endmodule