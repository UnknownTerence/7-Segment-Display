module seven_segment_decoder (input in, output [6:0] out);
	// in is the value from the counter
	// out is one-hot values for the display

	// out[6:0] = A B C D E F G	
	// zero       A B C D E F
	// one  	      B C
	// two  	    A B   D E   G
	// three  	  A B C D     G
	// four  	      B C     F G
	// five 	    A   C D   F G
	// six 		    A   C D E F G
	// seven 	    A B C
	// eight  	  A B C D E F G
	// nine  	    A B C D   F G

	assign out[6] = !((in == 4'd1) || (in == 4'd4));
	assign out[5] = !((in == 4'd5) || (in == 4'd6));
	assign out[4] = !(in == 4'd2);
	assign out[3] = !((in == 4'd1) || (in == 4'd4) || (in == 4'd7));
	assign out[2] = (in == 4'd0) || (in == 4'd2) ||(in == 4'd6) ||(in == 4'd8);
	assign out[1] = !((in == 4'd1) || (in == 4'd2) || (in == 4'd3) || (in == 4'd7));
	assign out[0] = !((in == 4'd0) || (in == 4'd1) || (in == 4'd7));
endmodule
