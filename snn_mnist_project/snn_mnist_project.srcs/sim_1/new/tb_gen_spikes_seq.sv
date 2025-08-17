`timescale 1ns / 1ps

module tb_gen_spikes_seq();
    // Parameters
    parameter NUM_PIXELS = 10;       // Reduced for simulation speed
    parameter SPIKE_STEPS = 4;       // Reduced timesteps
    parameter CLK_PERIOD = 10;       // 100 MHz clock
    
    // DUT Signals
    reg clk;
    reg reset;
    reg start;
    reg [7:0] pixel_value;
    wire spike_out;
    wire [9:0] pixel_idx;
    wire valid;
    wire busy;
    
    // Testbench variables
    reg [7:0] pixel_mem [0:NUM_PIXELS-1];
    integer cycle_count;
    integer spike_count;
    integer image_count;
    integer expected_spikes;
    
    // Instantiate DUT
    gen_spikes_seq #(
        .NUM_PIXELS(NUM_PIXELS),
        .spike_steps(SPIKE_STEPS)
    ) dut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .pixel_value(pixel_value),
        .spike_out(spike_out),
        .pixel_idx(pixel_idx),
        .valid(valid),
        .busy(busy)
    );
    
    // Clock generation
    always #(CLK_PERIOD/2) clk = ~clk;
    
    // Initialize pixel memory with test pattern
    integer i;  // Declare loop variable separately for older Verilog
    initial begin
        for (i = 0; i < NUM_PIXELS; i = i + 1) begin
            // Linear gradient: 0, 28, 56, ... 252
            pixel_mem[i] = i * 28;
        end
    end
    
    // Main test sequence
    initial begin
        // Initialize signals
        clk = 0;
        reset = 1;
        start = 0;
        pixel_value = 0;
        cycle_count = 0;
        spike_count = 0;
        image_count = 0;
        expected_spikes = 0;
        
        // Reset sequence
        #(CLK_PERIOD * 2);
        reset = 0;
        #(CLK_PERIOD);
        
        // Test 1: Single image processing
        $display("Starting Image 1...");
        start = 1;
        #(CLK_PERIOD);
        start = 0;
        image_count = image_count + 1;
        
        // Wait for completion
        wait(!busy);
        $display("Image 1 completed in %0d cycles", cycle_count);
        $display("Total spikes: %0d", spike_count);
        
        // Test 2: Back-to-back image processing
        #(CLK_PERIOD * 5);
        $display("\nStarting Image 2...");
        start = 1;
        #(CLK_PERIOD);
        start = 0;
        image_count = image_count + 1;
        
        // Wait for completion
        wait(!busy);
        $display("Image 2 completed in %0d cycles", cycle_count);
        $display("Total spikes: %0d", spike_count);
        
        // Test 3: Reset during operation
        #(CLK_PERIOD * 5);
        $display("\nStarting Image 3...");
        start = 1;
        #(CLK_PERIOD);
        start = 0;
        
        // Apply reset mid-processing
        #(CLK_PERIOD * NUM_PIXELS);
        $display("Applying reset during processing...");
        reset = 1;
        #(CLK_PERIOD);
        reset = 0;
        
        // Final wait and finish
        #(CLK_PERIOD * 20);
        $display("\nSimulation completed");
        $finish;
    end
    
    // Pixel value driver
    always @(posedge clk) begin
        if (valid) begin
            pixel_value <= pixel_mem[pixel_idx];
        end else begin
            pixel_value <= 0;
        end
    end
    
    // Cycle and spike counter
    always @(posedge clk) begin
        if (reset) begin
            cycle_count <= 0;
            spike_count <= 0;
        end else begin
            cycle_count <= cycle_count + 1;
            
            if (spike_out && valid) begin
                spike_count <= spike_count + 1;
                $display("t=%0t: Spike @ idx=%0d (Pixel=%0d)", 
                         $time, pixel_idx, pixel_value);
            end
            
            // Reset counters for new image
            if (start) begin
                cycle_count <= 0;
                spike_count <= 0;
            end
        end
    end
    
    // Busy signal checker
    always @(posedge clk) begin
        if (busy) begin
            if (pixel_idx >= NUM_PIXELS) begin
                $display("ERROR: Invalid pixel index: %0d", pixel_idx);
                $finish;
            end
        end
    end
    
    // Valid signal checker (simplified from assertion)
    always @(posedge clk) begin
        if (valid && !reset) begin
            if (pixel_idx >= NUM_PIXELS) begin
                $display("ERROR: Invalid pixel_idx during valid!");
                $finish;
            end
        end
    end
    
    // Monitor LFSR behavior
    always @(posedge clk) begin
        if (valid) begin
            $display("t=%0t: idx=%0d pix=%0d LFSR=%0d spike=%b",
                     $time, pixel_idx, pixel_value, dut.lfsr, spike_out);
        end
    end
    
    // VCD file dump
    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, tb_gen_spikes_seq);
    end
endmodule