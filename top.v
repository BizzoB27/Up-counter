`include "counter.v"
module top;
	reg clk,rst;
	wire [2:0] count;
	up_counter dut (.clk(clk),.rst(rst),.count(count));
	initial begin 
		clk=0;
		forever #5 clk=~clk;
	end
	initial begin
		rst=1;
		#5;
		@(posedge clk)
		rst=0;
	end
	initial begin
		#200;
		$finish;
	end
endmodule

