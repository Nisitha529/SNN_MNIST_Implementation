`timescale 1ns / 1ps
module snn_layer_3 #(
  parameter NUM_NEURONS = 30,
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
    .BIAS            (16'b0000000000000000),
    .WEIGHT_FILE     ("w_3_0.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_00(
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
    .BIAS            (16'b0000001110000000),
    .WEIGHT_FILE     ("w_3_1.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_01(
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
    .BIAS            (16'b0000010000000000),
    .WEIGHT_FILE     ("w_3_2.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_02(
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
    .BIAS            (16'b0000010000000000),
    .WEIGHT_FILE     ("w_3_3.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_03(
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
    .BIAS            (16'b1111111110000000),
    .WEIGHT_FILE     ("w_3_4.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_04(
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
    .BIAS            (16'b0000000100000000),
    .WEIGHT_FILE     ("w_3_5.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_05(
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
    .BIAS            (16'b1111111000000000),
    .WEIGHT_FILE     ("w_3_6.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_06(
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
    .BIAS            (16'b1111110100000000),
    .WEIGHT_FILE     ("w_3_7.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_07(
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
    .BIAS            (16'b1111111010000000),
    .WEIGHT_FILE     ("w_3_8.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_08(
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
    .BIAS            (16'b0000000010000000),
    .WEIGHT_FILE     ("w_3_9.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_09(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[9]),
    .spike_out       (sp_o_data[9])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b0000000100000000),
    .WEIGHT_FILE     ("w_3_10.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_10(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[10]),
    .spike_out       (sp_o_data[10])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b0000010100000000),
    .WEIGHT_FILE     ("w_3_11.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_11(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[11]),
    .spike_out       (sp_o_data[11])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b0000010110000000),
    .WEIGHT_FILE     ("w_3_12.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_12(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[12]),
    .spike_out       (sp_o_data[12])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b1111111010000000),
    .WEIGHT_FILE     ("w_3_13.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_13(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[13]),
    .spike_out       (sp_o_data[13])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b0000101010000000),
    .WEIGHT_FILE     ("w_3_14.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_14(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[14]),
    .spike_out       (sp_o_data[14])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b1111101100000000),
    .WEIGHT_FILE     ("w_3_15.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_15(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[15]),
    .spike_out       (sp_o_data[15])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b0000010110000000),
    .WEIGHT_FILE     ("w_3_16.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_16(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[16]),
    .spike_out       (sp_o_data[16])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b0000111000000000),
    .WEIGHT_FILE     ("w_3_17.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_17(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[17]),
    .spike_out       (sp_o_data[17])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b1111101010000000),
    .WEIGHT_FILE     ("w_3_18.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_18(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[18]),
    .spike_out       (sp_o_data[18])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b1111111100000000),
    .WEIGHT_FILE     ("w_3_19.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_19(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[19]),
    .spike_out       (sp_o_data[19])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b1111111110000000),
    .WEIGHT_FILE     ("w_3_20.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_20(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[20]),
    .spike_out       (sp_o_data[20])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b0000111000000000),
    .WEIGHT_FILE     ("w_3_21.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_21(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[21]),
    .spike_out       (sp_o_data[21])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b0000010100000000),
    .WEIGHT_FILE     ("w_3_22.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_22(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[22]),
    .spike_out       (sp_o_data[22])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b0000011000000000),
    .WEIGHT_FILE     ("w_3_23.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_23(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[23]),
    .spike_out       (sp_o_data[23])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b0000100010000000),
    .WEIGHT_FILE     ("w_3_24.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_24(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[24]),
    .spike_out       (sp_o_data[24])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b0000000000000000),
    .WEIGHT_FILE     ("w_3_25.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_25(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[25]),
    .spike_out       (sp_o_data[25])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b0000011100000000),
    .WEIGHT_FILE     ("w_3_26.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_26(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[26]),
    .spike_out       (sp_o_data[26])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b0000010110000000),
    .WEIGHT_FILE     ("w_3_27.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_27(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[27]),
    .spike_out       (sp_o_data[27])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b1111111100000000),
    .WEIGHT_FILE     ("w_3_28.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_28(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[28]),
    .spike_out       (sp_o_data[28])
  );

  snn_neuron_mnist #(
    .V_TH            (V_TH),
    .BIAS            (16'b1111111100000000),
    .WEIGHT_FILE     ("w_3_29.mif"),
    .NUM_WEIGHTS     (30),
    .DATA_WIDTH      (DATA_WIDTH),
    .LEAK_FACTOR     (LEAK_FACTOR),
    .MEM_WIDTH       (MEM_WIDTH)
  ) neuron_3_29(
    .clk             (clk),
    .rst             (rst),
    
    .spike_in        (spike_in),
    .spike_valid     (spike_valid),
    .neuron_reset    (neuron_reset),
    
    .spike_out_valid (sp_o_val[29]),
    .spike_out       (sp_o_data[29])
  );

endmodule
