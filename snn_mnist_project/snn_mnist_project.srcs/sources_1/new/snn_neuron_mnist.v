`timescale 1ns / 1ps

module snn_neuron_mnist #(
  parameter  V_TH        = 128,        // Threshold voltage
  parameter  BIAS        = 0,          // Bias value
  parameter  WEIGHT_FILE = "weights.mif", // MIF file path
  parameter  NUM_WEIGHTS = 5,          // 16 weight locations
  parameter  DATA_WIDTH  = 16,          // Weight width
  parameter  LEAK_FACTOR = 5,          // Leak factor (percentage)
  parameter  MEM_WIDTH   = 32          // Membrane width
)(
  input       clk,
  input       rst,
  input       spike_in,         // 1-bit input spike
  input       spike_valid,      // Valid signal for spike_in
  input       neuron_reset,     // Synchronous reset for membrane voltage
  output reg  spike_out_valid,
  output reg  spike_out         // 1-bit output spike
);

  localparam ADDR_WIDTH = $clog2(NUM_WEIGHTS);

  // Weight memory (ROM)
  (* rom_style = "block" *) reg [DATA_WIDTH-1:0] weight_mem [NUM_WEIGHTS -1 : 0];
  
  // Membrane potential and control registers
  reg  signed [MEM_WIDTH-1:0]  voltage       = 0;
  reg  signed [MEM_WIDTH-1:0]  new_voltage   = 0;
  reg         [ADDR_WIDTH-1:0] spike_index   = 0;
  
  wire signed [16-1:0]         weighted_input;
  wire signed [MEM_WIDTH-1:0]  leak_adjusted;

  // Initialize weight memory
  initial begin
    $readmemb(WEIGHT_FILE, weight_mem);
  end

  // Calculate leak (fixed-point arithmetic)
  assign leak_adjusted = voltage - ((voltage * LEAK_FACTOR) >>> 7);
  
  // Weighted input calculation (fixed syntax error here)
  assign weighted_input = ($signed(weight_mem[spike_index])) + BIAS ;

  always @(posedge clk) begin
    if (rst || neuron_reset) begin
      voltage         <= 0;
      spike_out       <= 0;
      spike_index     <= 0;
      spike_out_valid <= 0;
    end else if (spike_valid) begin
      // Update membrane with leak and input
      
//      weighted_input <= ($signed(weight_mem[spike_index])) + BIAS;
      new_voltage      <= leak_adjusted + weighted_input;
      // Update weight index
//      spike_index       <= (spike_index == (1<<ADDR_WIDTH)-1) ? 0 : spike_index + 1;
      
//      voltage           <= leak_adjusted_r + ($signed(weight_mem[spike_index])) ;
////      leak_adjusted_r   <= leak_adjusted;
      
//      // Threshold check
//      if ((leak_adjusted + weighted_input) >= V_TH) begin
//        spike_out       <= 1'b1;
//        voltage         <= (leak_adjusted + weighted_input) - V_TH;
//        spike_out_valid <= 1'd1;
//      end else begin
//        spike_out       <= 1'b0;
//        spike_out_valid <= 1'd0;
//      end

      if (new_voltage >= V_TH) begin
        spike_out       <= 1'b1;
        voltage         <= new_voltage - V_TH;
        spike_out_valid <= 1'b1;
      end else begin
        spike_out       <= 1'b0;
        voltage         <= new_voltage;
        spike_out_valid <= 1'b0;
      end

      spike_index <= (spike_index == NUM_WEIGHTS - 1) ? 0 : spike_index + 1;

    end else begin
      // Apply leak only
//      leak_adjusted_r   <= leak_adjusted;
      voltage           <= leak_adjusted;
      spike_out         <= 1'b0;
      spike_out_valid   <= 1'b0;
    end
  end

endmodule