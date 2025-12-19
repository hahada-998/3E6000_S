module global_rst #(
	parameter C_RESET_TIMER_NUM = 10)
(
	input	clk,
	output	reg rst_n
);
 

reg [3:0] rst_init_cnt = 0;
wire rst_init_n; 
reg [63 : 0] timer_cnt; 
  
always @ (posedge clk) begin
	if(rst_init_cnt < 4'h8) begin
 		rst_init_cnt	<= rst_init_cnt + 1'b1;
 	end
 	else begin
 		rst_init_cnt	<= rst_init_cnt;
 	end
end 
 
assign rst_init_n	= rst_init_cnt[3];

always@(posedge clk or negedge rst_init_n) begin
	if(!rst_init_n) begin
		timer_cnt	<= 64'b0;	
		rst_n		<= 1'b0;
	end
	else if(timer_cnt < C_RESET_TIMER_NUM - 1) begin
		timer_cnt	<= timer_cnt + 1'b1;	
		rst_n		<= 1'b0;
	end
	else begin
		timer_cnt	<= timer_cnt;	
		rst_n		<= 1'b1;
	end	
end

endmodule
