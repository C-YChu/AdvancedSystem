module rom_coeff (
    input unsigned [3:0] addr,
    output reg signed [7:0] data
);
    always @(addr) begin
        case (addr)
            4'd0:  data = -12;
            4'd1:  data = 8'b11001011;
            4'd2:  data =  8'd88;
            4'd3:  data = 8'b11101100;
            4'd4:  data =  8'd11;
            4'd5:  data = 8'b10101110 ;
            4'd6:  data =  8'd100;
            4'd7:  data = 8'b10100101;
            4'd8:  data =  8'd31;
            4'd9:  data =  8'd118;
            4'd10: data = 8'b11010010 ;
            4'd11: data =  8'd75;
            4'd12: data = 8'b10111101;
            4'd13: data = 8'b10010111 ;
            4'd14: data =  8'd20;
            4'd15: data =  8'd97;
            default: data = 8'd0;
        endcase
    end
endmodule

