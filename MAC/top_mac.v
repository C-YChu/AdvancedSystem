module top_mac (
    input clk,
    input rst,
    output [15:0] result,
    output [19:0] resultfull,
    output done
);
    wire [4:0] count;
    wire [3:0] addr;
    wire [7:0] A_data, C_data;

    assign addr = count - 5'd3;

    counter28 u_counter(.clk(clk), .rst(rst), .count(count));
    rom_data u_romA(.addr(addr), .data(A_data));
    rom_coeff u_romC(.addr(addr), .data(C_data));  
    serial_mac u_mac(
        .clk(clk),
        .rst(rst),
        .count(count),
        .A(A_data),
        .C(C_data),
        .result(result),
	.resultfull(resultfull),
        .done(done)
    );
endmodule
