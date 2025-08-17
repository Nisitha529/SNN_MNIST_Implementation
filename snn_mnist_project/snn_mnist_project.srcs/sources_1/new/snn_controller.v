`timescale 1ns / 1ps

module snn_controller #(
  parameter PIXELS    = 784,  // 28x28 MNIST image
  parameter TIMESTEPS = 64    // Spike timestep per image
)(
  input        clk,
  input        reset,
  output       neuron_reset,   // Combinational output
  output reg [9:0] pixel_idx,  // Current pixel index (0-783)
  output reg [5:0] timestep,   // Current timestep (0-63)
  output reg   frame_done      // Image processing complete
);

  // FSM states
  localparam IDLE        = 2'd0;
  localparam PROCESSING  = 2'd1;
  localparam FRAME_DONE  = 2'd2;

  reg [1:0] state;

  // Combinational logic for neuron_reset
  assign neuron_reset = (reset || (state == IDLE));

  always @(posedge clk) begin
    if (reset) begin
      state        <= IDLE;
      pixel_idx    <= 10'd0;
      timestep     <= 6'd0;
      frame_done   <= 1'b0;
    end else begin
      case (state)
        IDLE: begin
          // Prepare for new frame: reset counters
          pixel_idx  <= 10'd0;
          timestep   <= 6'd0;
          frame_done <= 1'b0;  // Clear frame_done
          state      <= PROCESSING;
        end

        PROCESSING: begin
          // Update pixel index
          if (pixel_idx == PIXELS - 1) begin
            pixel_idx <= 10'd0;
            // Update timestep when wrapping pixels
            if (timestep == TIMESTEPS - 1) begin
              state <= FRAME_DONE;
            end else begin
              timestep <= timestep + 6'd1;
            end
          end else begin
            pixel_idx <= pixel_idx + 10'd1;
          end
        end

        FRAME_DONE: begin
          frame_done <= 1'b1;  // Signal frame completion
          state      <= IDLE;   // Transition to IDLE
        end

        default: begin
          state <= IDLE;  // Handle undefined states
        end
      endcase
    end
  end

endmodule