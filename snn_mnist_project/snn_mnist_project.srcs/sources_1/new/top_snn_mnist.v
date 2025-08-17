`timescale 1ns / 1ps

module top_snn_mnist #(
  parameter NUM_NEURONS = 30,
  parameter V_TH        = 256,
  parameter DATA_WIDTH  = 16,
  parameter LEAK_FACTOR = 5,
  parameter MEM_WIDTH   = 32  
)(
  input                       clk,
  input                       rst,
 
  input  [DATA_WIDTH - 1 : 0] axis_in_data,
  input                       axis_in_data_valid,
  output                      axis_in_data_ready,
  
  output                      intr
);
endmodule
