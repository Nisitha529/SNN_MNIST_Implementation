`timescale 1ns / 1ps

module tb_snn_controller();

    // Parameters for testbench
    parameter PIXELS = 10;       // Reduced from 784
    parameter TIMESTEPS = 4;     // Reduced from 64
    parameter CLK_PERIOD = 10;   // 100 MHz clock
    
    // Signals
    reg clk;
    reg reset;
    wire neuron_reset;
    wire [9:0] pixel_idx;
    wire [5:0] timestep;
    wire frame_done;
    
    // Test variables
    reg [31:0] test_num;
    reg [31:0] error_count;
    reg [31:0] expected_pixel;
    reg [31:0] expected_timestep;
    reg [31:0] i, j, ts, px;
    
    // Instantiate DUT
    snn_controller #(
        .PIXELS(PIXELS),
        .TIMESTEPS(TIMESTEPS)
    ) dut (
        .clk(clk),
        .reset(reset),
        .neuron_reset(neuron_reset),
        .pixel_idx(pixel_idx),
        .timestep(timestep),
        .frame_done(frame_done)
    );
    
    // Clock generation
    initial clk = 0;
    always #(CLK_PERIOD/2) clk = ~clk;
    
    // State name task
    reg [79:0] state_name;
    always @(dut.state) begin
        case (dut.state)
            2'd0: state_name = "IDLE";
            2'd1: state_name = "PROCESSING";
            2'd2: state_name = "FRAME_DONE";
            default: state_name = "UNKNOWN";
        endcase
    end
    
    // Main test sequence
    initial begin
        // Initialize variables
        test_num = 1;
        error_count = 0;
        
        // Initialize signals
        clk = 0;
        reset = 1;
        
        // Test 1: Reset behavior
        $display("Test %0d: Reset behavior", test_num);
        test_num = test_num + 1;
        #(CLK_PERIOD * 2);
        if (neuron_reset !== 1'b1 || pixel_idx !== 0 || timestep !== 0 || frame_done !== 1'b0) begin
            $display("ERROR: Reset values incorrect");
            error_count = error_count + 1;
        end
        
        // Release reset
        reset = 0;
        #(CLK_PERIOD);
        
        // Test 2: Initial state after reset
        $display("\nTest %0d: Initial state after reset", test_num);
        test_num = test_num + 1;
        if (neuron_reset !== 1'b0 || dut.state !== 2'd1) begin
            $display("ERROR: Not in PROCESSING state after reset release");
            error_count = error_count + 1;
        end
        
        // Test 3: Pixel index counting
        $display("\nTest %0d: Pixel index counting", test_num);
        test_num = test_num + 1;
        expected_pixel = 0;
        for (i = 0; i < PIXELS * 2; i = i + 1) begin
            #CLK_PERIOD;
            if (pixel_idx !== expected_pixel) begin
                $display("ERROR: Pixel index mismatch at cycle %0d: expected %0d, got %0d", 
                         i, expected_pixel, pixel_idx);
                error_count = error_count + 1;
            end
            expected_pixel = (expected_pixel == PIXELS-1) ? 0 : expected_pixel + 1;
        end
        
        // Test 4: Timestep counting
        $display("\nTest %0d: Timestep counting", test_num);
        test_num = test_num + 1;
        expected_timestep = 0;
        for (ts = 0; ts < TIMESTEPS; ts = ts + 1) begin
            for (px = 0; px < PIXELS; px = px + 1) begin
                #CLK_PERIOD;
                if (timestep !== expected_timestep) begin
                    $display("ERROR: Timestep mismatch at pixel %0d: expected %0d, got %0d", 
                             px, expected_timestep, timestep);
                    error_count = error_count + 1;
                end
            end
            expected_timestep = expected_timestep + 1;
        end
        
        // Test 5: Frame completion
        $display("\nTest %0d: Frame completion", test_num);
        test_num = test_num + 1;
        #CLK_PERIOD;
        if (dut.state !== 2'd2 || frame_done !== 1'b1) begin
            $display("ERROR: Not in FRAME_DONE state after frame completion");
            error_count = error_count + 1;
        end
        
        // Test 6: Return to IDLE and start new frame
        $display("\nTest %0d: Return to IDLE and new frame", test_num);
        test_num = test_num + 1;
        #CLK_PERIOD;
        if (dut.state !== 2'd0 || neuron_reset !== 1'b1) begin
            $display("ERROR: Not in IDLE state after FRAME_DONE");
            error_count = error_count + 1;
        end
        
        // Should automatically transition to PROCESSING
        #CLK_PERIOD;
        if (dut.state !== 2'd1 || neuron_reset !== 1'b0) begin
            $display("ERROR: Not in PROCESSING state after IDLE");
            error_count = error_count + 1;
        end
        
        // Test 7: Reset during operation
        $display("\nTest %0d: Reset during operation", test_num);
        test_num = test_num + 1;
        // Process some pixels
        for (j = 0; j < PIXELS * 1.5; j = j + 1) begin
            #CLK_PERIOD;
        end
        reset = 1;
        #CLK_PERIOD;
        if (neuron_reset !== 1'b1 || pixel_idx !== 0 || timestep !== 0 || frame_done !== 1'b0) begin
            $display("ERROR: Reset during operation failed");
            error_count = error_count + 1;
        end
        
        // Summary
        $display("\nTests completed with %0d errors", error_count);
        if (error_count == 0) $display("All tests PASSED");
        else $display("TEST FAILED");
        
        $finish;
    end
    
    // Real-time monitoring
    always @(posedge clk) begin
        $display("t=%0t: state=%s, neuron_reset=%b, pixel_idx=%0d, timestep=%0d, frame_done=%b",
                 $time, state_name, neuron_reset, pixel_idx, timestep, frame_done);
    end
    
    // VCD file dump
    initial begin
        $dumpfile("snn_controller_waves.vcd");
        $dumpvars(0, tb_snn_controller);
    end

endmodule