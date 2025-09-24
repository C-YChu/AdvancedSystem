module Add_sub(s,a,b,sel);

input  [3:0]a,b;
input sel;
output [4:0]s;
wire [4:0]ea,eb;

assign ea = {a[3],a};
assign eb = {b[3],b};
assign s = (sel == 0) ? ea+eb:ea+(~eb)+1'b1;

endmodule


//7+7
//-8+(-8)
//-8-(+7)
//7-(-8) 


//a-b = a+~b+1'b1;
//sign extended
//a3 a3 a2 a1 a0
//-a3*24 + a*23