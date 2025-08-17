import os
import numpy as np

# Configuration
scale = 128.0
v_th = 256
time_steps = 64
layer_sizes = [784, 30, 30, 30, 10]
layer_names = ["fc1", "fc2", "fc3", "fc4"]
bit_width = 16  # Set to 16 bits as per your requirement

def clamp_to_bit_width(value, bits):
    """Clamp value to fit within signed bit width range"""
    min_val = -(2**(bits-1))
    max_val = (2**(bits-1)) - 1
    return max(min_val, min(value, max_val))

def int_to_bin_string(value, bits):
    """Convert signed integer to two's complement binary string"""
    if value < 0:
        # Calculate two's complement for negative numbers
        value = (1 << bits) + value
    return format(value, f'0{bits}b')

def read_floats_from_file(filename):
    """Read float values from file with robust error handling"""
    values = []
    try:
        with open(filename, 'r') as f:
            for line in f:
                line = line.strip()
                if not line:
                    continue
                    
                # Handle potential malformed lines
                parts = line.split()
                for val in parts:
                    # Handle negative numbers and trailing dashes
                    if val.endswith('-') and len(val) > 1:
                        values.append(float(val))
                    elif val == '-':
                        values.append(0.0)
                    else:
                        try:
                            values.append(float(val))
                        except ValueError:
                            print(f"Warning: Could not convert '{val}' to float in {filename}. Using 0.0")
                            values.append(0.0)
    except FileNotFoundError:
        print(f"Error: File {filename} not found!")
    return values

def process_layer(layer_idx, input_size, output_size):
    """Process weights and biases for a single layer with binary output"""
    # Create directories
    weight_dir = f"weights/layer{layer_idx}"
    bias_dir = f"biases/layer{layer_idx}"
    os.makedirs(weight_dir, exist_ok=True)
    os.makedirs(bias_dir, exist_ok=True)
    
    # Process weights
    weight_file = f"{layer_names[layer_idx-1]}_weight.txt"
    print(f"Processing weights for layer {layer_idx} from {weight_file}")
    
    all_weights = read_floats_from_file(weight_file)
    required_weights = input_size * output_size
    
    # Validate weight count
    if len(all_weights) < required_weights:
        print(f"Warning: Only {len(all_weights)} weights found, expected {required_weights}. Padding with zeros.")
        all_weights += [0.0] * (required_weights - len(all_weights))
    elif len(all_weights) > required_weights:
        print(f"Warning: {len(all_weights)} weights found, expected {required_weights}. Truncating excess.")
        all_weights = all_weights[:required_weights]
    
    # Process each neuron's weights
    for neuron_idx in range(output_size):
        neuron_weights = []
        for pixel_idx in range(input_size):
            pos = pixel_idx * output_size + neuron_idx
            # Scale, clamp, and convert to binary
            weight = all_weights[pos] * scale
            clamped = clamp_to_bit_width(int(round(weight)), bit_width)
            bin_str = int_to_bin_string(clamped, bit_width)
            neuron_weights.append(bin_str)
        
        filename = os.path.join(weight_dir, f"w_{layer_idx}_{neuron_idx}.mif")
        with open(filename, 'w') as f:
            f.write("\n".join(neuron_weights))
        print(f"  Created weight file: {filename} with {len(neuron_weights)} weights")

    # Process biases
    bias_file = f"{layer_names[layer_idx-1]}_bias.txt"
    print(f"Processing biases for layer {layer_idx} from {bias_file}")
    
    bias_values = read_floats_from_file(bias_file)
    
    # Validate bias count
    if len(bias_values) < output_size:
        print(f"Warning: Only {len(bias_values)} biases found, expected {output_size}. Padding with zeros.")
        bias_values += [0.0] * (output_size - len(bias_values))
    elif len(bias_values) > output_size:
        print(f"Warning: {len(bias_values)} biases found, expected {output_size}. Truncating excess.")
        bias_values = bias_values[:output_size]
    
    # Create separate bias files for each neuron
    for neuron_idx, bias_val in enumerate(bias_values):
        # Scale, clamp, and convert to binary
        scaled_bias = bias_val * scale
        clamped = clamp_to_bit_width(int(round(scaled_bias)), bit_width)
        bin_str = int_to_bin_string(clamped, bit_width)
        
        filename = os.path.join(bias_dir, f"b_{layer_idx}_{neuron_idx}.mif")
        with open(filename, 'w') as f:
            f.write(bin_str)
        print(f"  Created bias file: {filename} with value {bin_str}")

# Write configuration file
def write_config():
    config_content = f"""# SNN Configuration Parameters
SCALE = {scale}
V_TH = {v_th}
TIME_STEPS = {time_steps}
LAYER_SIZES = {layer_sizes}
BIT_WIDTH = {bit_width}
"""
    with open("snn_config.py", 'w') as f:
        f.write(config_content)
    print("Created configuration file: snn_config.py")

# Process all layers
print("Starting SNN parameter processing...")
print(f"Scale factor: {scale}")
print(f"Threshold voltage: {v_th}")
print(f"Time steps: {time_steps}")
print(f"Bit width: {bit_width}")
print(f"Layer sizes: {layer_sizes}\n")

for i in range(1, len(layer_sizes)):
    print(f"Processing layer {i} ({layer_names[i-1]})")
    print(f"  Input size: {layer_sizes[i-1]}, Output size: {layer_sizes[i]}")
    process_layer(i, layer_sizes[i-1], layer_sizes[i])

write_config()
print("\nAll layers processed successfully!")