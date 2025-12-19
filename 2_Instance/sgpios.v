
//apply to 74lv165/74lv594/595, big end
module sgpios #(		
	parameter  DATA_WIDTH = 96
)
(
    input 	wire 		rst_n		,   // Reset signal, active low
	input   wire 		sclock		,	// SGPIO SCLK 
	input	wire		sload		,	// SGPIO SLOAD
    input 	wire 		sdataout	,   // SGPIO output serial data, initiator to target
	output 	reg 		sdatain	    ,   // SGPIO input serial data, target to initiator
    input 	wire [DATA_WIDTH-1:0] tx_data		,  	// 96-bit send data, initiator parallel-out to initiator serial-out
	output 	reg  [DATA_WIDTH-1:0] rx_data		 	// 96-bit recieved data, target serial-in to target parallel-out
	
	
);

//if start true -> sclk output
//              -> sload output 5-bit clk low -> output 1-bit high @ posedge sclk -> output low @ posedge sclk (start translation) until translation done
//                                                                                -> output initiator serial-out data
//
// sclock = 100KHz  -----       -----       -----       -----       -----       -----       -----       -----       -----       ----------- -----       -----       -----       -----       -----
//                       \     /     \     /     \     /     \     /     \     /     \     /     \     /     \     /     \     /  ......   /     \     /     \     /     \     /     \     /
//                        -----       -----       -----       -----       -----       -----       -----       -----       ----- -----------       -----       -----       -----       -----
//
// sload            -----                                                                   -----------       
//                       \                                                                 /           \           
//                        -----------------------------------------------------------------             -----------------------------------------------------------------------------------------     
//
// sdataout         ----------------------------------------------------------------------------------- ----------- ----------- ----------- ----------- ----------- ----------- ----------- -----
//                                                                                                     |   bit0    |   bit1    |   bit2    |  ......   |   bit93   |   bit94   |   bit95   |      
//                                                                                                      ----------- ----------- ----------- ----------- ----------- ----------- ----------- 
//
// sdatain          -------------------------------------------------------------------------------------- ----------- ----------- ----------- ----------- ----------- ----------- ----------- --
//                                                                                                        |   bit0    |   bit1    |   bit2    |  ......   |   bit93   |   bit94   |   bit95   |      
//                                                                                                         ----------- ----------- ----------- ----------- ----------- ----------- ----------- 



    reg [DATA_WIDTH-1:0] shift_reg_rx  ;    
    reg [DATA_WIDTH-1:0] shift_reg_tx  ;    
	
	//RX, recieve data from initiator serial-out
	always @(negedge sclock or negedge rst_n ) begin
		if (!rst_n ) begin
			shift_reg_rx <= {DATA_WIDTH{1'b0}} ;
		end 
		else begin 
			shift_reg_rx	<= {shift_reg_rx[DATA_WIDTH-2:0],sdataout} ; 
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


	//TX, translate serial data to initiator
	always @(posedge sclock or negedge rst_n or negedge sload) begin
		if (!rst_n ) begin
			sdatain       <= 1'b1 ;
			shift_reg_tx  <= {DATA_WIDTH{1'b0}} ;
		end 
		else if (!sload ) begin
			shift_reg_tx  <= tx_data ;
			sdatain       <= shift_reg_tx[DATA_WIDTH-1] ; 
		end 
		else begin 
			sdatain       <= shift_reg_tx[DATA_WIDTH-2] ; 
			shift_reg_tx  <= shift_reg_tx << 1 ; 
		end 
	end 	
	
endmodule
