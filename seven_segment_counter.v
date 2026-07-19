module seven_segment_counter (input clk, input reset, output out);

	wire [3:0] ZERO = 4'd0,
		ONE = 4'd1,
		TWO = 4'd2,
		THREE = 4'd3,
		FOUR = 4'd4,
		FIVE = 4'd5,
		SIX = 4'd6,
		SEVEN = 4'd7,
		EIGHT = 4'd8,
		NINE = 4'd9;

	reg [3:0] state, next_state;

	always @(*) begin
		case (state)
      ZERO: next_state = ONE;
			ONE: next_state = TWO;
			TWO: next_state = THREE;
			THREE: next_state = FOUR;
			FOUR: next_state = FIVE;
			FIVE: next_state = SIX;
			SIX: next_state = SEVEN;
			SEVEN: next_state = EIGHT;
			EIGHT: next_state = NINE;
			NINE: next_state = ZERO;
			default: next_state = ZERO;
		endcase
	end

	always @(posedge clk) begin
		if (reset) state <= ZERO;
		else state <= next_state;
	end

	assign out = state;
endmodule
