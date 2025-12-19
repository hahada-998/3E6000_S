
//apply to 74lv165/74lv594/595, little end
module sgpiom_le #(		
	parameter  DATA_WIDTH = 8
)
(
    input 	wire 		clk			,	// input clk
    input 	wire 		rst_n		,   // Reset signal, active low
    input 	wire 		start		,   // Translation start signal
    output 	reg 		tx_done     ,   // Translation done flag
    //output 	reg 		rx_done     ,   // Translation done flag
    output  wire 		sclock		,	// SGPIO SCLK 
    output	reg		    sload		,	// SGPIO SLOAD
    output 	reg 		sdataout	,   // SGPIO output serial data, initiator serial-out
    input 	wire 		sdatain	    ,   // SGPIO input serial data, target serial-in
    input 	wire [DATA_WIDTH-1:0] tx_data		,  	// 96-bit send data, initiator parallel-out to initiator serial-out
    output 	reg [DATA_WIDTH-1:0] rx_data		 	// 96-bit recieved data, target serial-in to target parallel-out
	
	
);

//if start true -> sclk output
//              -> sload output 5-bit clk low -> output 1-bit high @ posedge sclk -> output low @ posedge sclk (start translation) until translation done
//                                                                                -> output initiator serial-out data
//
// sclock = 100KHz  -----       -----       -----       -----       -----       -----       -----       -----       -----       ----------- -----       -----       -----       -----
//                       \     /     \     /     \     /     \     /     \     /     \     /     \     /     \     /     \     /  ......   /     \     /     \     /     \     /
//                        -----       -----       -----       -----       -----       -----       -----       -----       ----- -----------       -----       -----       -----
//
// sload            -----                                                                   -----------       
//                       \                                                                 /           \           
//                        -----------------------------------------------------------------             -----------------------------------------------------------------------------     
//
// sdataout         ----------------------------------------------------------------------- ----------- ----------- ----------- ----------- ----------- ----------- ----------- -----
//                                                                                         |   bit0    |   bit1    |   bit2    |  ......   |   bit93   |   bit94   |   bit95   |      
//                                                                                          ----------- ----------- ----------- ----------- ----------- ----------- ----------- 
//
// sdatain          -------------------------------------------------------------------------- ----------- ----------- ----------- ----------- ----------- ----------- ----------- --
//                                                                                            |   bit0    |   bit1    |   bit2    |  ......   |   bit93   |   bit94   |   bit95   |      
//                                                                                             ----------- ----------- ----------- ----------- ----------- ----------- ----------- 


	localparam  CNT_WIDTH  = cal_width(DATA_WIDTH) ;

	function integer cal_width;
		input [63:0] value;
		begin
			value = value >> 1;
			for (cal_width = 0; value > 0; cal_width = cal_width + 1) begin
				value = value >> 1;
			end
		end
	endfunction    



	localparam  S_IDLE_TX   = 3'b000  ;
	localparam  S_START_TX  = 3'b001  ;	
	localparam  S_DATA_TX   = 3'b010  ;
	localparam  S_DONE_TX   = 3'b011  ;

	localparam  S_IDLE_RX   = 3'b000  ;
	localparam  S_START_RX  = 3'b001  ;	
	localparam  S_DATA_RX   = 3'b010  ;
	localparam  S_DONE_RX   = 3'b011  ;
	
	reg [2:0]  state_tx ;
	reg [2:0]  state_rx ;
	reg [CNT_WIDTH:0]  bit_cnt_tx ;
	reg [CNT_WIDTH:0]  bit_cnt_rx ;
    reg [DATA_WIDTH-1:0] shift_reg_tx  ;    
    reg [DATA_WIDTH-1:0] shift_reg_rx  ;   
	reg         sclk ;
	reg         sclk_o ;
	reg [6:0]  cnt_clk ;
	reg [6:0]  cnt_clk_o ;
	reg         clk_out_en ;
	reg         rx_start_flag ;
	
	assign  sclock   = clk_out_en ? sclk_o : 1'b1 ; 
	
	
	always @(posedge clk or negedge rst_n) begin
		if (!rst_n) begin
			sclk    <= 1'b0  ;
			cnt_clk <= 7'b0  ;
		end 
		else if (cnt_clk == 7'd125) begin  // input clk = 25MHz, generate sclk = 100KHz
			sclk    <= ~sclk ;
			cnt_clk <= 7'b0  ;
		end 
		else begin
			cnt_clk <= cnt_clk + 1'b1 ;
		end  
	end 
	
	reg [CNT_WIDTH+1:1] count ;
	always @(posedge clk or negedge clk_out_en) begin
		if (!clk_out_en) begin
			count     <= {(CNT_WIDTH+1){1'b0}}   ;
			sclk_o    <= 1'b1  ;
			cnt_clk_o <= 7'b0  ;
		end 
		else if (count == 2*DATA_WIDTH-1 ) begin
			count   <= {(CNT_WIDTH+1){1'b0}}   ;
		end 
		else if (cnt_clk_o == 7'd125 && count < 2*DATA_WIDTH-1) begin  // input clk = 25MHz, generate sclk = 100KHz
			sclk_o    <= ~sclk_o ;
			cnt_clk_o <= 7'b0  ;
			count   <= count + 1 ;
		end 
		else begin
			cnt_clk_o <= cnt_clk_o + 1'b1 ;
		end  
	end 
	
	
	always @(posedge sclk or negedge rst_n) begin
		if (!rst_n) begin
			sload         <= 1'b1 ;
			clk_out_en    <= 1'b0 ;
			rx_start_flag <= 1'b0 ;
			sdataout      <= 1'b1 ;
			tx_done       <= 1'b0 ;
			state_tx      <= S_IDLE_TX ;
			bit_cnt_tx    <= {CNT_WIDTH{1'b0}} ;
			shift_reg_tx  <= {DATA_WIDTH{1'b0}} ;
		end 
		else begin 
			case (state_tx)
				S_IDLE_TX: begin
					if (start) begin
						tx_done   <= 1'b0 ;
						clk_out_en <= 1'b0 ;
						bit_cnt_tx   <= {CNT_WIDTH{1'b0}} ;
						shift_reg_tx <= tx_data ;
						state_tx     <= S_START_TX ;
					end 
					else begin
						clk_out_en <= 1'b0 ;
						state_tx     <= S_IDLE_TX ;
					end 
				end 
				S_START_TX: begin
					if (bit_cnt_tx < 'd2) begin
					//if (bit_cnt_tx < DATA_WIDTH) begin
						clk_out_en <= 1'b0 ;
						sload     <= 1'b0 ;
						bit_cnt_tx   <= bit_cnt_tx + 1'b1 ;
						state_tx     <= S_START_TX ;
					end 
					else begin
						clk_out_en <= 1'b0 ;
						sload      <= 1'b1 ;
						rx_start_flag <= 1'b1 ;
						bit_cnt_tx    <= {CNT_WIDTH{1'b0}} ;
						state_tx      <= S_DATA_TX ;
					end 
				end 
				S_DATA_TX: begin
					if (bit_cnt_tx < DATA_WIDTH) begin
						clk_out_en <= 1'b1 ;
						rx_start_flag <= 1'b0 ;
						sdataout     <= shift_reg_tx[0] ; 
						shift_reg_tx <= {1'b0,shift_reg_tx[DATA_WIDTH-1:1]} ; 
						bit_cnt_tx      <= bit_cnt_tx + 1 ;
						state_tx        <= S_DATA_TX ;
					end 
					else begin
						clk_out_en <= 1'b0 ;
						sload     <= 1'b1 ;
						bit_cnt_tx   <= {CNT_WIDTH{1'b0}} ;
						state_tx     <= S_DONE_TX  ;
					end 
				end 
				S_DONE_TX: begin
					tx_done  <= 1'b1 ;
					if (bit_cnt_tx < 'd2) begin
					//if (bit_cnt_tx < DATA_WIDTH) begin
						sload     <= 1'b0 ;
						bit_cnt_tx   <= bit_cnt_tx + 1'b1 ;
						state_tx     <= S_DONE_TX ;
					end 
					else begin
						sload     <= 1'b1 ;
						bit_cnt_tx   <= {CNT_WIDTH{1'b0}} ;
						state_tx     <= S_IDLE_TX ;
					end 
				end 
				default: begin
					state_tx         <= S_IDLE_TX  ;
				end 
			endcase  		
		end 	
	end  
	
	//RX, recieve data from initiator serial-out
	always @(negedge sclock or negedge rst_n ) begin
		if (!rst_n ) begin
			shift_reg_rx <= {DATA_WIDTH{1'b0}} ;
		end 
		else begin
			shift_reg_rx	<= {sdatain,shift_reg_rx[DATA_WIDTH-1:1]} ; 
		end 
	end  
	always @ (negedge sload or negedge rst_n ) begin
		if (!rst_n ) begin
			rx_data	<= {DATA_WIDTH{1'b0}} ;
		end 
		else begin
			rx_data	<= shift_reg_rx ;
		end
	end

	
	
endmodule
