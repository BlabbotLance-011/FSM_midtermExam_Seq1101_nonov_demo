module top_seq_1101_no(hex10s,hex, out, clk_led, in, clk_in, rst);
	input in;
	input rst;
	output[0:6] hex10s;
	output[0:6] hex;
	output out;
	wire[3:0] state;
	
	input clk_in; // clock from cpld
	wire clk; // divided clock to be connected to sequential block
	output clk_led; // led indicator for clock
	
	clk_div divider(clk, clk_led, clk_in);
	
	seq_1101_no sequential(out, state, in, clk, rst);
	
	bcd_2digit converter(hex10s, hex, state);

endmodule