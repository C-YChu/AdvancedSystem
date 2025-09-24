module conv_1d_16tap1 (
    input wire clk,              // System clock
    input wire reset,            // Reset signal, active high
    input wire In_st,            // Input start signal
    input wire [15:0] data_in,   // Input data (A values)
    input wire [15:0] c0, c1, c2, c3, c4, c5, c6, c7,    // Fixed convolution kernel coefficients
    input wire [15:0] c8, c9, c10, c11, c12, c13, c14, c15,
    output reg Out_st,           // Output start signal
    output reg [31:0] data_out   // Convolution result output
);

    // Registers for input delay line
    reg [15:0] a_reg [0:15];
    
    // Registers for multiplication results
    reg [31:0] mult_res [0:15];
    
    // First stage adder outputs (4 groups)
    reg [31:0] add_stage1 [0:3];
    
    // Second stage adder outputs (2 groups)
    reg [31:0] add_stage2 [0:1];
    
    // Control counter for input processing
    reg [5:0] counter;
    
    // Track number of inputs processed
    reg [5:0] input_count;
    
    // Track number of outputs produced
    reg [4:0] output_count;
    
    // Pipeline control signals
    reg pipe_valid_1, pipe_valid_2, pipe_valid_3;
    
    // Loop variables
    integer i, j;
    
    // Input delay line shift register logic
    always @(posedge clk) begin
        if (reset) begin
            for (i = 0; i < 16; i = i + 1) begin
                a_reg[i] <= 16'h0000;
            end
            input_count <= 0;
        end else if (In_st || counter > 0) begin
            // Only shift in new data if we haven't reached 32 inputs yet
            if (input_count < 32) begin
                // Shift the delay line
                a_reg[0] <= data_in;
                for (j = 0; j < 15; j = j + 1) begin
                    a_reg[j+1] <= a_reg[j];
                end
                
                // Update input count when we actually shift in data
                if (In_st || counter > 0) begin
                    input_count <= input_count + 1;
                end
            end
        end
    end
    
    // Counter logic for tracking input sequence
    always @(posedge clk) begin
        if (reset) begin
            counter <= 0;
            output_count <= 0;
        end else if (In_st) begin
            counter <= 1;
        end else if (counter > 0) begin
            // Continue counting until all processing is complete
            if (output_count < 16 || pipe_valid_1 || pipe_valid_2 || pipe_valid_3) begin
                counter <= counter + 1;
            end else begin
                counter <= 0;
            end
        end
    end
    
    // Pipeline Stage 1: Multiplication
    always @(posedge clk) begin
        if (reset) begin
            for (i = 0; i < 16; i = i + 1) begin
                mult_res[i] <= 32'h00000000;
            end
            pipe_valid_1 <= 1'b0;
        end else if (In_st || counter > 0) begin
            mult_res[0] <= a_reg[15] * c0;  // Note the reversed order: newest input with C0
            mult_res[1] <= a_reg[14] * c1;
            mult_res[2] <= a_reg[13] * c2;
            mult_res[3] <= a_reg[12] * c3;
            mult_res[4] <= a_reg[11] * c4;
            mult_res[5] <= a_reg[10] * c5;
            mult_res[6] <= a_reg[9] * c6;
            mult_res[7] <= a_reg[8] * c7;
            mult_res[8] <= a_reg[7] * c8;
            mult_res[9] <= a_reg[6] * c9;
            mult_res[10] <= a_reg[5] * c10;
            mult_res[11] <= a_reg[4] * c11;
            mult_res[12] <= a_reg[3] * c12;
            mult_res[13] <= a_reg[2] * c13;
            mult_res[14] <= a_reg[1] * c14;
            mult_res[15] <= a_reg[0] * c15;  // Oldest input with C15
            
            // Set valid flag for first pipeline stage
            // Only valid when we have at least 16 inputs in the registers
            pipe_valid_1 <= (input_count >= 16) ? 1'b1 : 1'b0;
        end else begin
            pipe_valid_1 <= 1'b0;
        end
    end
    
    // Pipeline Stage 2: First level adder tree (16 to 4)
    always @(posedge clk) begin
        if (reset) begin
            for (i = 0; i < 4; i = i + 1) begin
                add_stage1[i] <= 32'h00000000;
            end
            pipe_valid_2 <= 1'b0;
        end else begin
            add_stage1[0] <= mult_res[0] + mult_res[1] + mult_res[2] + mult_res[3];
            add_stage1[1] <= mult_res[4] + mult_res[5] + mult_res[6] + mult_res[7];
            add_stage1[2] <= mult_res[8] + mult_res[9] + mult_res[10] + mult_res[11];
            add_stage1[3] <= mult_res[12] + mult_res[13] + mult_res[14] + mult_res[15];
            
            pipe_valid_2 <= pipe_valid_1;
        end
    end
    
    // Pipeline Stage 3: Second level adder tree (4 to 2)
    always @(posedge clk) begin
        if (reset) begin
            add_stage2[0] <= 32'h00000000;
            add_stage2[1] <= 32'h00000000;
            pipe_valid_3 <= 1'b0;
        end else begin
            add_stage2[0] <= add_stage1[0] + add_stage1[1];
            add_stage2[1] <= add_stage1[2] + add_stage1[3];
            
            pipe_valid_3 <= pipe_valid_2;
        end
    end
    
    // Pipeline Stage 4: Final addition and output
    always @(posedge clk) begin
        if (reset) begin
            data_out <= 32'h00000000;
            Out_st <= 1'b0;
            output_count <= 0;
        end else begin
            // Default state for Out_st is 0
            
            
           
                // Only produce outputs until we reach 16
                if ( counter > 19 && output_count < 16) begin
		    Out_st = 1'b0;
                    data_out <= add_stage2[0] + add_stage2[1];
                    output_count <= output_count + 1;

                end else if (counter > 18) begin
                // Only assert Out_st for one clock cycle per output
                Out_st = 1'b1;
 		
                end 
            
        end
    end

endmodule
