module test;

reg [3:0]a,b;
reg sel;
wire [4:0]s;

//AddSub4 as(s,a,b,sel);
Add_sub as(s,a, b, sel);

parameter	t = 200;

initial
begin
   //7+7
  a = 4'b0111;
  b = 4'b0111;
  sel = 1'b0;
  #t //-8+-8
  a = 4'b1000;
  b = 4'b1000;
  sel = 1'b0;
  #t //-8-(+7)
  a = 4'b1000;
  b = 4'b0111;
  sel = 1'b1;
   #t //7-(-8)
  a = 4'b0111;
  b = 4'b1000;
  sel = 1'b1;
  #t
  a = 4'b1000;
  b = 4'b0111;
  sel = 1'b1;
  
  #t
   a = 4'b0111;
  b = 4'b1000;
  sel = 1'b0;
  #t 	
      	// 5-1
	a = 4'd5;
  b = 4'd1;
 	sel = 1'b1;
 	#t
  $stop;
end
endmodule