module gen_spikes_seq #(
    parameter NUM_PIXELS = 784,
    parameter integer spike_steps = 64
)(
    input  wire        clk,
    input  wire        reset,
    input  wire        start,
    input  wire [7:0]  pixel_value,
    output wire        spike_out,
    output wire [9:0]  pixel_idx,
    output wire        valid,
    output wire        busy
);

    reg [7:0] lfsr;
    reg [9:0] idx;
    reg [15:0] step_count;
    reg running;
    
    assign busy = running;
    assign valid = running;
    assign pixel_idx = idx;
    assign spike_out = (running && (lfsr < pixel_value)) ? 1'b1 : 1'b0;
    
    always @(posedge clk) begin
        if (reset) begin
            running <= 0;
            idx <= 0;
            step_count <= 0;
            lfsr <= 8'h01;
        end else begin
            if (start && !busy) begin
                running <= 1;
                idx <= 0;
                step_count <= 0;
                lfsr <= 8'h01; // Reset LFSR per image
            end 
            else if (running) begin
                // Update LFSR (x^8 + x^6 + x^5 + x^4 + 1)
                lfsr <= {lfsr[6:0], lfsr[7] ^ lfsr[5] ^ lfsr[4] ^ lfsr[3]};
                
                // Update pixel index
                idx <= (idx == NUM_PIXELS-1) ? 0 : idx + 1;
                
                // Terminate after spike_steps full passes
                step_count <= step_count + 1;
                if (step_count >= (NUM_PIXELS * spike_steps) - 1)
                    running <= 0;
            end
        end
    end
endmodule