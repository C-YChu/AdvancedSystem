`timescale 1ns/1ps

module tb_top_mac;
    reg clk;
    reg rst;
    wire [15:0] result;
    wire signed[19:0] resultfull;

    wire done;

    // Instantiate the DUT
    top_mac dut (
        .clk(clk),
        .rst(rst),
        .result(result),
	.resultfull(resultfull),
        .done(done)
    );

    // 40 MHz clock = 25 ns period
    always #12.5 clk = ~clk;

    // 模擬資料記憶體
    reg signed [7:0] A_mem [0:15];
    reg signed [7:0] C_mem [0:15];
    integer i;
    reg signed [19:0] golden;

    initial begin
        $display("===== Serial-16 MAC Testbench Start =====");
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_top_mac);

        // 初始化輸入資料
        A_mem[0]=31;   A_mem[1]=118;  A_mem[2]=-46;  A_mem[3]=75;
        A_mem[4]=-67;  A_mem[5]=-105; A_mem[6]=20;   A_mem[7]=97;
        A_mem[8]=-12;  A_mem[9]=-53;  A_mem[10]=88;  A_mem[11]=-20;
        A_mem[12]=11;  A_mem[13]=-82; A_mem[14]=100; A_mem[15]=-91;

        C_mem[0]=-12;  C_mem[1]=-53;  C_mem[2]=88;   C_mem[3]=-20;
        C_mem[4]=11;   C_mem[5]=-82;  C_mem[6]=100;  C_mem[7]=-91;
        C_mem[8]=31;   C_mem[9]=118;  C_mem[10]=-46; C_mem[11]=75;
        C_mem[12]=-67; C_mem[13]=-105;C_mem[14]=20;  C_mem[15]=97;

        // 計算正確答案 (20-bit)
        golden = 0;
        for (i = 0; i < 16; i = i + 1) begin
            golden = golden + A_mem[i] * C_mem[i];
        end

        clk = 0;
        rst = 1;
        #50;   // Reset 兩個時脈週期
        rst = 0;

        // 等待 done 訊號
        wait (done == 1);

        $display("\n==== MAC result====");
	$display("module result (20-bit)   = %d (0x%h)", resultfull, resultfull);
	$display("Golden result (20-bit) = %d (0x%h)", golden, golden[19:0]);
        $display("module result    = %d (0x%h)", result, result);
        $display("expected result (cutting)    = %d (0x%h)", golden[19:4], golden[19:4]);
 	if (resultfull === golden) begin
            $display("PASS-one!!!!!!!!!");
        end
        if (result === golden[19:4]) begin
            $display("PASS-TWO!!!!!!!!!");
        end else begin
            $display("FAILED!!!!");
        end

        #50;
        $finish;
    end
endmodule
