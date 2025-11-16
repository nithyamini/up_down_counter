//RTL to design 4 bit loadable binary synchronous up down counter.

module up_down_counter(clk,rst,load,up_downbar,data,count);

	input clk,rst,load,up_downbar;
	input [3:0]data;
	output reg [3:0]count;
	
	always@(posedge clk)
	begin
		if(rst)
			count <= 4'b0;
		else if(load)
			count <=data;
		else if(up_downbar == 1'b0)
			count <= count -1'b1;
		else
			count <= count+1'b1;
	end
endmodule
