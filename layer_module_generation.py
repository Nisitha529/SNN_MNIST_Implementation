import os
import math

# Configuration
v_th = 256
layer_sizes = [784, 30, 30, 30, 10]
layer_names = ["fc1", "fc2", "fc3", "fc4"]

def get_weight_file_length(layer_idx, neuron_idx):
    """Get the number of weights in a weight file by counting lines"""
    weight_path = f"weights/layer{layer_idx}/w_{layer_idx}_{neuron_idx}.mif"
    try:
        with open(weight_path, 'r') as f:
            return sum(1 for line in f if line.strip())
    except FileNotFoundError:
        print(f"Warning: Weight file {weight_path} not found.")
        return 0

def read_bias_value(layer_idx, neuron_idx):
    """Read exactly 16-bit bias value from .mif file"""
    bias_path = f"biases/layer{layer_idx}/b_{layer_idx}_{neuron_idx}.mif"
    try:
        with open(bias_path, 'r') as f:
            content = f.read().strip()
            # Ensure we have exactly 16 bits
            if len(content) != 16:
                # print(f"Warning: Bias file {bias_path} has {len(content)} bits (expected 16). Truncating/padding.")
                content = content[:16].ljust(16, '0')  # Truncate or pad to 16 bits
            return f"16'b{content}"
    except FileNotFoundError:
        print(f"Warning: Bias file {bias_path} not found. Using 0 as default.")
        return "16'b0000000000000000"

def generate_layer_module(layer_idx, input_size, output_size):
    """Generate Verilog module for a single layer"""
    module_name = f"snn_layer_{layer_idx}"
    filename = f"{module_name}.v"
    
    with open(filename, 'w') as f:
        # Write module header
        f.write(f"`timescale 1ns / 1ps\n")
        
        f.write(f"module {module_name} #(\n")
        f.write(f"  parameter NUM_NEURONS = {output_size},\n")
        f.write(f"  parameter V_TH        = {v_th},\n")
        f.write(f"  parameter DATA_WIDTH  = 16,\n")
        f.write(f"  parameter LEAK_FACTOR = 5,\n")
        f.write(f"  parameter MEM_WIDTH   = 32\n")
        f.write(f")(\n")
        f.write(f"  input                        clk,\n")
        f.write(f"  input                        rst,\n")
        f.write(f"  \n")
        f.write(f"  input                        spike_in,\n")
        f.write(f"  input                        spike_valid,\n")
        f.write(f"  input                        neuron_reset,\n")
        f.write(f"  \n")
        f.write(f"  output [NUM_NEURONS - 1 : 0] sp_o_val,\n")
        f.write(f"  output [NUM_NEURONS - 1 : 0] sp_o_data\n")
        f.write(f");\n\n")
        
        # Generate neuron instantiations
        for neuron_idx in range(output_size):
            # Read and format bias value as 16-bit binary
            bias_binary = read_bias_value(layer_idx, neuron_idx)
            
            # Get number of weights and weight file name
            num_weights = get_weight_file_length(layer_idx, neuron_idx)
            if num_weights == 0:
                num_weights = 1  # Default to 1 to avoid zero
            weight_file = f"w_{layer_idx}_{neuron_idx}.mif"  # Only filename, no path
            
            # Format neuron index with leading zeros
            neuron_idx_str = f"{neuron_idx:02d}"
            
            f.write(f"  snn_neuron_mnist #(\n")
            f.write(f"    .V_TH            (V_TH),\n")
            f.write(f"    .BIAS            ({bias_binary}),\n")
            f.write(f"    .WEIGHT_FILE     (\"{weight_file}\"),\n")
            f.write(f"    .NUM_WEIGHTS     ({num_weights}),\n")
            f.write(f"    .DATA_WIDTH      (DATA_WIDTH),\n")
            f.write(f"    .LEAK_FACTOR     (LEAK_FACTOR),\n")
            f.write(f"    .MEM_WIDTH       (MEM_WIDTH)\n")
            f.write(f"  ) neuron_{layer_idx}_{neuron_idx_str}(\n")
            f.write(f"    .clk             (clk),\n")
            f.write(f"    .rst             (rst),\n")
            f.write(f"    \n")
            f.write(f"    .spike_in        (spike_in),\n")
            f.write(f"    .spike_valid     (spike_valid),\n")
            f.write(f"    .neuron_reset    (neuron_reset),\n")
            f.write(f"    \n")
            f.write(f"    .spike_out_valid (sp_o_val[{neuron_idx}]),\n")
            f.write(f"    .spike_out       (sp_o_data[{neuron_idx}])\n")
            f.write(f"  );\n\n")
        
        f.write(f"endmodule\n")
    
    print(f"Created: {filename}")

# Generate all layer modules
for i in range(1, len(layer_sizes)):
    print(f"\nGenerating layer {i} module")
    print(f"Input size: {layer_sizes[i-1]}, Output size: {layer_sizes[i]}")
    generate_layer_module(i, layer_sizes[i-1], layer_sizes[i])

print("\nAll layer modules generated successfully!")