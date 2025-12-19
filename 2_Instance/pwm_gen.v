module pwm_gen #(
	parameter		INPUT_REFCLK_MHZ	= 33 ,
    parameter		GEN_FREQ_KHZ		= 25   
) 
(
    input			clk     ,
    input			rst_n   ,
    input   [7:0]	DutyCycle_P_percent  ,
    output  reg   	r_pwm_out
);
	localparam  CNT_NUM  = INPUT_REFCLK_MHZ * 1000 / GEN_FREQ_KHZ ;
	localparam  CNT_WIDTH = cal_width(CNT_NUM) ;
	
	function integer cal_width;
    input [63:0] value;
    begin
        value = value >> 1;
        for (cal_width = 0; value > 0; cal_width = cal_width + 1) begin
            value = value >> 1;
        end
    end
endfunction  
	
	reg	[CNT_WIDTH:0] r_cnt ;
	wire [CNT_WIDTH:0] duty_cycle;
	assign duty_cycle = 10*DutyCycle_P_percent ;
    //Generate PWM
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            r_cnt <= 10'd0;
            r_pwm_out <= 1'b0;
        end else begin
            if (r_cnt == CNT_NUM) begin
                r_cnt <= 10'd0;
            end else begin
                r_cnt <= r_cnt + 10'd1;
            end
            if (r_cnt < duty_cycle)
                r_pwm_out <= 1'b1; // 高电平
            else
                r_pwm_out <= 1'b0; // 低电平
        end
    end

endmodule
