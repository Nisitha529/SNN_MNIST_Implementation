`timescale 1ns / 1ps

module tb_snn_layer_1;

  parameter NUM_NEURONS = 30;
  parameter V_TH        = 256;
  parameter NUM_WEIGHTS = 128;  // Using 128 timesteps for brevity
  parameter DATA_WIDTH  = 16;
  parameter LEAK_FACTOR = 5;
  parameter MEM_WIDTH   = 32;

  // Inputs
  reg clk;
  reg rst;
  reg spike_in;
  reg spike_valid;
  reg neuron_reset;

  // Outputs
// Outputs
  wire [NUM_NEURONS-1:0] sp_o_val;
  wire [NUM_NEURONS-1:0] sp_o_data;
    
  // Register-based spike pattern (128 bits here; can extend to 784 if needed)
  reg [0:127] spike_pattern = 128'b10110101100110101101101011011010110110101100110101101101011011011011010110011010110110101101101011011010110011010110110101101101;

  integer i;

  // Instantiate DUT
  snn_layer_1 #(
    .NUM_NEURONS (NUM_NEURONS),
    .V_TH        (V_TH),
    .DATA_WIDTH  (DATA_WIDTH),
    .LEAK_FACTOR (LEAK_FACTOR),
    .MEM_WIDTH   (MEM_WIDTH)
  ) dut (
    .clk          (clk),
    .rst          (rst),
    .spike_in     (spike_in),
    .spike_valid  (spike_valid),
    .neuron_reset (neuron_reset),
    .sp_o_val     (sp_o_val),
    .sp_o_data    (sp_o_data)
  );

  // Clock generation
  always #5 clk = ~clk;

  // Testbench logic
  initial begin
    clk          = 0;
    rst          = 1;
    spike_in     = 0;
    spike_valid  = 0;
    neuron_reset = 0;

    // Reset pulse
    #20 rst = 0;

    // Send spikes over time
    for (i = 0; i < NUM_WEIGHTS; i = i + 1) begin
      @(posedge clk);
      spike_in    = spike_pattern[i];
      spike_valid = spike_pattern[i];
      @(posedge clk);
      spike_in    = 0;
      spike_valid = 0;
    end

    #100;
    $finish;
  end

  // Monitor outputs
  initial begin
    $display("Time\tSpikeIn\tValid\tSpikesOut_Val\tSpikesOut_Data");
    forever begin
      @(posedge clk);
      $display("%4t\t%b\t%b\t%032b\t%032b", $time, spike_in, spike_valid, sp_o_val, sp_o_data);
    end
  end

endmodule
