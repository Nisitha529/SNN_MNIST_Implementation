`timescale 1ns / 1ps
module snn_layer_4 #(
  parameter NUM_NEURONS = 10,
  parameter V_TH        = 256,
  parameter DATA_WIDTH  = 16,
  parameter LEAK_FACTOR = 5,
  parameter MEM_WIDTH   = 32
)(
  input                            clk,
  input                            rst,
  
  input                            spike_in,
  input                            spike_valid,
  input                            neuron_reset,
  
  output reg [NUM_NEURONS - 1 : 0] sp_o_val,
  output reg [NUM_NEURONS - 1 : 0] sp_o_data
);

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b1111110110000000),
    .WEIGHT_FILE     ("w_4_0.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_4_00(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[0]),
    .spike_out       (sp_o_data[0])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b1111110100000000),
    .WEIGHT_FILE     ("w_4_1.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_4_01(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[1]),
    .spike_out       (sp_o_data[1])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b0000011010000000),
    .WEIGHT_FILE     ("w_4_2.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_4_02(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[2]),
    .spike_out       (sp_o_data[2])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b1111011010000000),
    .WEIGHT_FILE     ("w_4_3.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_4_03(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[3]),
    .spike_out       (sp_o_data[3])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b0000011000000000),
    .WEIGHT_FILE     ("w_4_4.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_4_04(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[4]),
    .spike_out       (sp_o_data[4])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b0000001000000000),
    .WEIGHT_FILE     ("w_4_5.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_4_05(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[5]),
    .spike_out       (sp_o_data[5])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b1111101100000000),
    .WEIGHT_FILE     ("w_4_6.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_4_06(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[6]),
    .spike_out       (sp_o_data[6])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b1111111100000000),
    .WEIGHT_FILE     ("w_4_7.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_4_07(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[7]),
    .spike_out       (sp_o_data[7])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b0000001000000000),
    .WEIGHT_FILE     ("w_4_8.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_4_08(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[8]),
    .spike_out       (sp_o_data[8])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b0000001100000000),
    .WEIGHT_FILE     ("w_4_9.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_4_09(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[9]),
    .spike_out       (sp_o_data[9])
  );

endmodule
