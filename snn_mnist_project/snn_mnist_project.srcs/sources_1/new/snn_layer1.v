module SNN_Layer1 #(
    parameter NUM_NEURONS = 30,
    parameter NUM_INPUTS = 784,
    parameter WEIGHT_WIDTH = 16,
    parameter integer V_TH = 256
)(
    input  wire clk,
    input  wire reset,
    input  wire neuron_reset,       // reset signal for all neurons at frame boundary
    // Interface to spike generator:
    input  wire spike_in,           // spike from input pixel
    input  wire [9:0] input_idx,    // pixel index
    input  wire input_valid,
    // Outputs:
    output wire [NUM_NEURONS-1:0] spikes_out   // spike outputs from all neurons
);
    genvar n;
    generate 
        for (n = 0; n < NUM_NEURONS; n = n + 1) begin : neuron_array
            snn_neuron_seq #(
                .NUM_INPUTS(NUM_INPUTS),
                .WEIGHT_WIDTH(WEIGHT_WIDTH),
                .BIAS(BIAS_L1[n]),       // BIAS_L1 array holds bias for neuron n
                .V_TH(V_TH),
                .IDX_WIDTH($clog2(NUM_INPUTS))
            ) neuron_inst (
                .clk(clk),
                .reset(reset),
                .input_valid(input_valid),
                .spike_in(spike_in),
                .in_idx(input_idx),
                .neuron_reset(neuron_reset),
                .spike_out(spikes_out[n])
            );
        end
    endgenerate
endmodule
