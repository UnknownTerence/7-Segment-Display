module top_module (input clk, input reset, output [6:0] seg);

  wire [3:0] num;

  seven_segment_counter counter (.clk(clk), .reset(reset), .out(num));
  seven_segment_decoder decoder (.in(num), .out(seg));
endmodule
