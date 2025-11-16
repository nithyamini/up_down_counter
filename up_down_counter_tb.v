//module up_down_counter(clk,rst,load,up_downbar,data,count);

module up_down_counter_tb();

	reg clk,rst,load,up_downbar;
	reg [3:0]data;
	wire [3:0]count;
	
	up_down_counter DUT (clk,rst,load,up_downbar,data,count);
	//clock generation
	initial
	begin
		clk = 1'b0;
		forever
			#5 clk = ~clk;
	end
	
	task initialise;
	begin
		rst = 1'b1;
		load = 1'b0;
		up_downbar = 1'b0;
		data = 4'b0;
	end
	endtask
	
	task reset;
	begin
		@(negedge clk)
			rst = 1'b1;
		@(negedge clk)
			rst = 1'b0;
	end
	endtask
	
	task en_load;
	begin
		@(negedge clk)
			load=1'b1;
	end
	endtask
	task dis_load;
	begin
		@(negedge clk)
			load=1'b0;
	end
	endtask
	
	task upcount;
	begin
		@(negedge clk)
			up_downbar = 1'b1;
	end
	endtask
	
	task downcount;
	begin
		@(negedge clk)
			up_downbar = 1'b0;
	end
	endtask
	task loading (input [3:0]k);
	begin
		@(negedge clk)
			data=k;
	end
	endtask
	initial
	begin
		initialise;
		reset;
		//en_load;
		upcount;
		//loading(4);
		//dis_load;
		#200;
		reset;
		//en_load;
		downcount;
		//loading(12);
		//#10;
		//dis_load;
		#200;
	end
initial	#500	$finish();
endmodule