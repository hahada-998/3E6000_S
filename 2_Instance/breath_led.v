module breath_led
(
    input           clk     ,
    input           rst_n   ,
    output          led_n
);

reg [12:0]   period  ;
reg [12:0]   pwm     ;
reg    		  r_state ;
reg			  flag	  ;
//reg [7:0]   r_pwm_n_num ;
localparam 	S0	=	1'b0	;
localparam	S1	=	1'b1	;


assign  led_n   =   (period < pwm) ? 1'b1 : 1'b0   ;

//breath_period = period_value_max * pwm_value_max / clk_freq_hz * 2
//breath_freq   = 1 / breath_period
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        period          <=  13'h0    ;
        pwm             <=  13'd5600   ;
        r_state         <=  S0    ;
    end
    else begin
        case (r_state)
            S0 : begin
                if (period < 13'd5600) begin
                    period      <=  period + 1'b1   ;
                    r_state		<=	S0			;
                end
                else if (period == 13'd5600) begin
                    period      <=  13'h0            ;
                    r_state     <=  S1            ;
                end
                 else begin
                    r_state     <=  S0            ;
                end
            end
            S1 : begin
                if (pwm > 13'h0 && flag) begin
                    pwm         <=  pwm - 13'd1      ;
                    r_state     <=  S0            ; 
                end 
                else if (!flag) begin
                    pwm         <=  pwm + 13'd1      ;
                    r_state     <=  S0            ;
                end
                else begin
                    r_state     <=  S1            ;
                end
            end
            default: r_state    <=  S0            ;
        endcase
    end 
end  

always @( posedge clk or negedge rst_n ) begin
	if (!rst_n) begin
    	flag 		<=	1'b0	;
    end 
    else if (pwm == 13'h0) begin
    	flag		<=	1'b0 	;
    end 
    else if (pwm == 13'd5600) begin
    	flag 		<= 	1'b1	;
    end 
    else begin
    	flag 		<= 	flag	;
    end 	
	
end 


endmodule
