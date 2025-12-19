module freq_gen #(
	parameter C_CLK_PERIOD_NS 	= 30.30,
	parameter C_GEN_FREQ_HZ		= 1
)
(
	input	clk,
	input	reset_n,
	output	reg freq_out
 );
 
 function integer clogb2;
	input [63:0] value;
	begin
		value = value - 1;
		for (clogb2 = 0; value > 0; clogb2 = clogb2 + 1) begin
			value = value >> 1;
		end
	end
endfunction    
 
localparam FREQ_CNT_WIDTH = clogb2(((10**9)/C_CLK_PERIOD_NS)/(C_GEN_FREQ_HZ*2));
localparam FREQ_CNT_NUM	  = ((10**9)/C_CLK_PERIOD_NS)/(C_GEN_FREQ_HZ*2);

reg [FREQ_CNT_WIDTH-1 : 0] freq_gen_cnt;

always@(posedge clk) begin
	if(!reset_n) begin
		freq_gen_cnt <= 1'b0;
		freq_out	 <= 1'b0;
	end
	else if(freq_gen_cnt <= FREQ_CNT_NUM - 1) begin
		freq_gen_cnt <= freq_gen_cnt + 1'b1;
		freq_out	 <= freq_out;
	end
	else begin
		freq_gen_cnt <= 1'b0;
		freq_out	 <= ~freq_out;
	end
end

endmodule
