module conv_1d_16tap_tb;
    // Test bench parameters
    reg clk;                  // System clock
    reg reset;                // Reset signal
    reg In_st;                // Input start signal
    reg [15:0] data_in;       // Input data
    reg flag = 0;

    // Convolution coefficients
    reg [15:0] c0, c1, c2, c3, c4, c5, c6, c7;
    reg [15:0] c8, c9, c10, c11, c12, c13, c14, c15;
    
    // Output signals
    wire Out_st;              // Output start signal
    wire [31:0] data_out;     // Output data
    
    // Input data memory (for test pattern)
    reg [15:0] input_data [0:31];
    
    // Expected output memory (for verification)
    reg [31:0] expected_out [0:15];
    
    // Test status
    integer i, j, out_index, errors;
    
    // Instantiate the DUT (Device Under Test)
    conv_1d_16tap1 dut (
        .clk(clk),
        .reset(reset),
        .In_st(In_st),
        .data_in(data_in),
        .c0(c0), .c1(c1), .c2(c2), .c3(c3), .c4(c4), .c5(c5), .c6(c6), .c7(c7),
        .c8(c8), .c9(c9), .c10(c10), .c11(c11), .c12(c12), .c13(c13), .c14(c14), .c15(c15),
        .Out_st(Out_st),
        .data_out(data_out)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 100MHz clock
    end
    
    // Test procedure
    initial begin
        // Initialize signals
        reset = 1;
        In_st = 0;
        data_in = 0;
        errors = 0;
        out_index = 0;
        
        // Initialize convolution coefficients (simple example)
        // Each coefficient is set to its index + 1 for easy verification
        c0 = 1; c1 = 2; c2 = 3; c3 = 4;
        c4 = 5; c5 = 6; c6 = 7; c7 = 8;
        c8 = 9; c9 = 10; c10 = 11; c11 = 12;
        c12 = 13; c13 = 14; c14 = 15; c15 = 16;
        
        // Initialize test input data
        // Simple ramp for easy verification
        for (i = 0; i < 32; i = i + 1) begin
            input_data[i] = i + 1;
        end
        
        // Pre-calculate expected outputs for the 16 outputs
        // This follows the convolution calculation pattern:
        // Out[t] = A[t]*C0 + A[t+1]*C1 + ... + A[t+15]*C15
        // For Out0: A0*C0 + A1*C1 + ... + A15*C15
        // For Out1: A1*C0 + A2*C1 + ... + A16*C15
        // And so on...
        
        // Calculate expected outputs
        for (i = 0; i < 16; i = i + 1) begin
            expected_out[i] = 0;
            for (j = 0; j < 16; j = j + 1) begin
                expected_out[i] = expected_out[i] + (i+j+1) * (j+1);
            end
        end
        
        // Apply reset
        #20;
        reset = 0;
        #10;
        
        // Start sending input data
        In_st = 1;
	
#10
	In_st = 0;

        data_in = input_data[0];
       
     
        
        // Send remaining input data
        for (i = 0; i < 32; i = i + 1) begin
            data_in = input_data[i];
            #10;
        end
        
        // Wait for all outputs to be processed
        #200;
        
	
        // Display test results
        $display("Test completed with %0d errors", errors);
        $finish;
    end
    
    // Monitor outputs and compare with expected values
    always @(posedge clk) begin
        if (data_out>0) begin
            if (out_index < 16) begin
                $display("Output %0d: %0d, Expected: %0d", out_index, data_out, expected_out[out_index]);
                
                if (data_out != expected_out[out_index]) begin
                    $display("ERROR: Mismatch at output %0d", out_index);
                    errors = errors + 1;
                end
                
                out_index = out_index + 1;
            end
        end
    end

    // Monitor to verify In_st and Out_st behavior
    always @(posedge clk) begin
        if (In_st)
            $display("Time %0t: In_st active, data_in = %0d", $time, data_in);
        if (Out_st)
            $display("Time %0t: Out_st active, data_out = %0d", $time, data_out);
    end

endmodule
