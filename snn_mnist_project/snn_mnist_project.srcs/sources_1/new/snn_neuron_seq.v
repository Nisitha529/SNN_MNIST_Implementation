module snn_neuron_seq #(
    parameter integer NUM_INPUTS = 784,
    parameter WEIGHT_WIDTH = 16,    // bit-width of weights (fixed-point)
    parameter integer BIAS = 0,     // neuron bias (integer constant)
    parameter integer V_TH = 256,   // spike threshold
    parameter IDX_WIDTH = 10        // bit-width for input index (e.g., 10 bits for 784)
)(
    input  wire clk,
    input  wire reset,
    input  wire input_valid,
    input  wire spike_in,
    input  wire [IDX_WIDTH-1:0] in_idx,
    input  wire neuron_reset,   // reset signal for this neuron (e.g., end of frame or layer processing)
    output reg  spike_out
);
    // Weight memory (signed integers)
    reg signed [WEIGHT_WIDTH-1:0] weight_mem [0:NUM_INPUTS-1];
    initial begin
        // Initialize weights from file (e.g., MIF or HEX) or via parameters
        // For example:
        // $readmemh("w_layer1_neuron0.mem", weight_mem);
    end

    reg signed [31:0] v_temp;
    // Bias and threshold
    reg signed [15:0] bias_val;
    initial bias_val = BIAS;
    
    // Membrane potential and partial sum
    reg signed [31:0] voltage = 0;
    reg signed [31:0] partial_sum = 0;
    
    // Track the last input index to detect end-of-timestep
    reg [IDX_WIDTH-1:0] prev_idx = 0;
    
    always @(posedge clk) begin
        if (reset || neuron_reset) begin
            // Reset neuron state
            voltage     <= 32'd0;
            partial_sum <= 32'd0;
            prev_idx    <= 0;
            spike_out   <= 1'b0;
        end else if (input_valid) begin
            // Accumulate weight if a spike occurred for this input
            if (spike_in) begin
                partial_sum <= partial_sum + weight_mem[in_idx];
            end
            // If we've reached the last input of the timestep, finalize this timestep
            if (in_idx == NUM_INPUTS-1) begin
                // Add bias once per timestep (at end of processing inputs)
                partial_sum <= partial_sum + bias_val;
                // Update membrane potential and check for spike
                // (We use a non-blocking assignment in a second always block to ensure correct order)
            end
            prev_idx <= in_idx;
        end
    end

    // Separate block to handle threshold logic at end of timestep
    always @(posedge clk) begin
        if (reset || neuron_reset) begin
            spike_out <= 1'b0;
            // (voltage reset handled above)
        end else if (input_valid && in_idx == NUM_INPUTS-1) begin
            // Compute new membrane potential
            v_temp = voltage + partial_sum;
            if (v_temp > V_TH) begin
                v_temp    = v_temp - V_TH;
                spike_out <= 1'b1;
            end else begin
                spike_out <= 1'b0;
            end
            // Update voltage for next timestep and clear partial_sum
            voltage     <= v_temp;
            partial_sum <= 32'd0;
        end
    end
endmodule
