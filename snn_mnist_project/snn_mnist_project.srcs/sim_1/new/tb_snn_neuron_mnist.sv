`timescale 1ns / 1ps

module tb_snn_neuron_mnist;

  parameter V_TH        = 128;
  parameter BIAS        = 0;
  parameter WEIGHT_FILE = "w_1_0.mif";
  parameter NUM_WEIGHTS = 784;
  parameter DATA_WIDTH  = 16;
  parameter LEAK_FACTOR = 5;
  parameter MEM_WIDTH   = 32;

  // Signals
  reg clk;
  reg rst;
  reg spike_in;
  reg spike_valid;
  reg neuron_reset;
  wire spike_out;

  // Clock generation (100 MHz)
  always #5 clk = ~clk;

  // Instantiate DUT
  snn_neuron_mnist #(
    .V_TH        (V_TH),
    .BIAS        (BIAS),
    .WEIGHT_FILE (WEIGHT_FILE),
    .NUM_WEIGHTS (NUM_WEIGHTS),
    .DATA_WIDTH  (DATA_WIDTH),
    .LEAK_FACTOR (LEAK_FACTOR),
    .MEM_WIDTH   (MEM_WIDTH)
  ) dut (
    .clk          (clk),
    .rst          (rst),
    .spike_in     (spike_in),
    .spike_valid  (spike_valid),
    .neuron_reset (neuron_reset),
    .spike_out    (spike_out)
  );

  // Stimulus
  integer i;
  reg [0:31] spike_pattern = 32'b10010001000100010001000100010001;

  initial begin
    // Initialization
    clk          = 0;
    rst          = 1;
    spike_in     = 0;
    spike_valid  = 0;
    neuron_reset = 0;

    // Reset pulse
    #20;
    rst = 0;

    // Apply 32 timesteps of input spikes based on pattern
    for (i = 0; i < 32; i = i + 1) begin
      @(posedge clk);
      spike_in    = spike_pattern[i];
      spike_valid = spike_pattern[i];
      @(posedge clk);
      spike_in    = 0;
      spike_valid = 0;
    end

    // End simulation
    #50;
    $finish;
  end

  // Monitor
  initial begin
    $display("Time\tSpikeIn\tValid\tSpikeOut\tVoltage");
    $monitor("%4t\t%b\t%b\t%b\t\t%d", $time, spike_in, spike_valid, spike_out, dut.voltage);
  end

endmodule
