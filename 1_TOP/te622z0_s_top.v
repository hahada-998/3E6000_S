module te622z0_s_top (

//================================================
//=======        FAN Signals        ==============
//================================================

input			FAN_FRONT_TACH3				,	//M2
input			FAN_FRONT_TACH4				,	//L1
input			FAN_FRONT_TACH7				,	//N1
input			FAN_REAR_TACH1				,	//P1
input			FAN_REAR_TACH2				,	//M1
input			FAN_REAR_TACH3				,	//N2
input			FAN_REAR_TACH4				,	//L2
input			PAL_OCP2_FAN_FOO			,	//F9
input			PAL_OCP2_FAN_PRSNT_N		,	//A7
output			PAL_LOM_FAN_ON_AUX			,	//C6



//================================================
//=======        BMC Signals        ==============
//================================================

output			PAL_BMC_SS_CLK				,	//P15
output			PAL_BMC_SS_LOAD_N			,	//M15
output			PAL_BMC_SS_DATA_OUT			,	//R20
input			PAL_BMC_SS_DATA_IN			,	//N15

output			BMC_RESERVE_0				,	//G9
output			BMC_RESERVE_1				,	//B10
output			BMC_RESERVE_2				,	//N14
output			BMC_RESERVE_4				,	//G7
output			BMC_RESERVE_5				,	//B15
output			BMC_RESERVE_6				,	//B18
output			BMC_RESERVE_7				,	//D10
output			BMC_RESERVE_8				,	//P20
output			BMC_RESERVE_9				,	//B12
output			BMC_RESERVE_10				,	//L14
output			BMC_RESERVE_11				,	//G15
output			BMC_RESERVE_12				,	//H15
output			BMC_RESERVE_13				,	//H16
output			BMC_RESERVE_14				,	//K15
output			BMC_RESERVE_15				,	//M14
output			BMC_RESERVE_16				,	//L15
output			BMC_RESERVE_17				,	//B20
output			BMC_RESERVE_18				,	//P19
output			BMC_RESERVE_19				,	//B11

input			PAL_BMC_UART1_TX			,	//K17
output			PAL_BMC_UART1_RX			,	//A8

input			PAL_BMC_UART4_TX			,	//G12
output			PAL_BMC_UART4_RX			,	//D12

input			CPU0_BMC_UART1_TX			,	//J15
output			CPU0_BMC_UART1_RX			,	//K14

output			PAL_BMC_DBG_UART1_TX		,	//T10 
input			PAL_BMC_DBG_UART1_RX		,	//V9 

input			BMC_I2C3_PAL_S_SCL			,	//C11
inout			BMC_I2C3_PAL_S_SDA			,	//D11

input			BMC_I2C3_PAL_S_SCL1			,	//A20
inout			BMC_I2C3_PAL_S_SDA1			,	//B9

output			PAL_BMC_NCSI_CLK_50M		,	//B4,	NCSI_CLK_50M 




//================================================
//=======        CPU Signals        ==============
//================================================

output			C0D01_NMIN					,	//P2
output			C0D23_NMIN					,	//H1
output			C1D01_NMIN					,	//J4
output			C1D23_NMIN					,	//J3

output			C0D0_GPIO4					,	//C4, CPU0 DIE0 PCIE_PRESENTn0
output			C0D0_GPIO5					,	//F6, CPU0 DIE0 PCIE_PRESENTn1
output			C0D1_GPIO4					,	//F5, CPU0 DIE1 PCIE_PRESENTn0
output			C0D1_GPIO5					,	//D2, CPU0 DIE1 PCIE_PRESENTn1
output			C0D2_GPIO4					,	//C1, CPU0 DIE2 PCIE_PRESENTn0
output			C0D2_GPIO5					,	//E4, CPU0 DIE2 PCIE_PRESENTn1
output			C0D3_GPIO4					,	//C3, CPU0 DIE2 PCIE_PRESENTn0
output			C0D3_GPIO5					,	//E3, CPU0 DIE2 PCIE_PRESENTn1

output			C1D0_GPIO4					,	//L5, CPU1 DIE0 PCIE_PRESENTn0
output			C1D0_GPIO5					,	//L6, CPU1 DIE0 PCIE_PRESENTn1
output			C1D1_GPIO4					,	//F1, CPU1 DIE1 PCIE_PRESENTn0
output			C1D1_GPIO5					,	//F2, CPU1 DIE1 PCIE_PRESENTn1
output			C1D2_GPIO4					,	//G2, CPU1 DIE2 PCIE_PRESENTn0
output			C1D2_GPIO5					,	//H2, CPU1 DIE2 PCIE_PRESENTn1
output			C1D3_GPIO4					,	//K2, CPU1 DIE3 PCIE_PRESENTn0
output			C1D3_GPIO5					,	//H4, CPU1 DIE3 PCIE_PRESENTn1

input			C1D0_GPIO10					,	//M5
input			C1D0_GPIO11					,	//M4
input			C1D0_GPIO12					,	//M3
input			C1D0_GPIO14					,	//L3
input			C1D0_GPIO15					,	//L4

input			C1D3_GPIO10					,	//K1
input			C1D3_GPIO11					,	//J2
input			C1D3_GPIO12					,	//J5
input			C1D3_GPIO14					,	//K4
input			C1D3_GPIO15					,	//L7

input			C0D1_I2C1_SCL_LV33			,	//K20
output			C0D1_I2C1_SDA_LV33			,	//J19
input			C1D1_I2C1_SCL_LV33			,	//J17
output			C1D1_I2C1_SDA_LV33			,	//H17


//================================================
//=======      THROTTLE Signals     ==============
//================================================

output			CPU_MCIO0_GPU_THROTTLE_N	,	//N17
output			CPU_MCIO1_GPU_THROTTLE_N	,	//J20
output			CPU_MCIO2_GPU_THROTTLE_N	,	//H20
output			CPU_MCIO3_GPU_THROTTLE_N	,	//E20
output			CPU_MCIO4_GPU_THROTTLE_N	,	//N19
output			CPU_MCIO5_GPU_THROTTLE_N	,	//R6
output			CPU_MCIO6_GPU_THROTTLE_N	,	//V6
output			CPU_MCIO7_GPU_THROTTLE_N	,	//Y3
output			CPU_MCIO8_GPU_THROTTLE_N	,	//W8
output			CPU_MCIO9_GPU_THROTTLE_N	,	//Y11
output			CPU_MCIO10_GPU_THROTTLE_N	,	//W11

output			PAL_THROTTLE_RISER1			,	//H18
output			PAL_THROTTLE_RISER2			,	//V14


//================================================
//=======     CPLD_M_S EXCHANGE     ==============
//================================================

input			CPLD_M_S_SGPIO_CLK			,	//F10
input			CPLD_M_S_SGPIO_LD_N			,	//D16
input			CPLD_M_S_SGPIO_MOSI			,	//C16
output			CPLD_M_S_SGPIO_MISO			,	//C20

output			FAN_INLET_TACH3				,	//F15, CPLD_M_S_EXCHANGE_S1, reuse for FAN_INLET_TACH3
output			FAN_INLET_TACH4				,	//D14, CPLD_M_S_EXCHANGE_S2, reuse for FAN_INLET_TACH4
output			FAN_OUTLET_TACH1			,	//C14, CPLD_M_S_EXCHANGE_S3, reuse for FAN_OUTLET_TACH1
output			FAN_OUTLET_TACH2			,	//D15, CPLD_M_S_EXCHANGE_S4, reuse for FAN_OUTLET_TACH2
output			FAN_OUTLET_TACH3			,	//Y16, CPLD_M_S_EXCHANGE_S5, reuse for FAN_OUTLET_TACH3
output			FAN_OUTLET_TACH4			,	//W16, CPLD_M_S_EXCHANGE_S6, reuse for FAN_OUTLET_TACH4
input			CPLD_M_S_EXCHANGE_S7		,	//Y17
input			CPLD_M_S_EXCHANGE_S8		,	//W17
input			CPLD_M_S_EXCHANGE_S9		,	//Y18
input			CPLD_M_S_EXCHANGE_S10		,	//W18


//================================================
//=======            OCP            ==============
//================================================


output			PAL_UART4_OCP_DEBUG_TX		,	//D17
input			PAL_UART4_OCP_DEBUG_RX		,	//D20

output			PAL_OCP_NCSI_SW_EN_N		,	//E14
output			PAL_OCP_NCSI_CLK_50M		,	//A4

output			OCP_SS_4U_CLK				,	//A12
output			OCP_SS_4U_LD_N				,	//A15
input			OCP_SS_4U_DATA				,	//A13

input			PAL_OCP_PRSNT_N				,	//A9
input			PAL_OCP_RISER_CPLD			,	//D8

input			CPLD_REG_I2C_SCL			,	//F11, PAL_CPU1_OCP_SCL, use for bmc access cpld_i2c_reg			
inout			CPLD_REG_I2C_SDA			,	//B14, PAL_CPU1_OCP_SDA, use for bmc access cpld_i2c_reg			


//================================================
//=======            OCP1           ==============
//================================================

output			PAL_OCP1_NCSI_EN_N			,	//C15
output			PAL_OCP1_NCSI_CLK_50M		,	//B19

output			PAL_OCP1_SS_LD_N			,	//A14
output			PAL_OCP1_SS_CLK				,	//E7
input			PAL_OCP1_SS_DATA_IN			,	//B16
output			PAL_OCP1_SS_DATA_OUT		,	//F7

output			OCP1_UART_TX				,	//A17
input			OCP1_UART_RX				,	//A18

input			PAL_TMP_OCP1_4U_ALERT_N		,	//A16
input			PAL_OCP1_4U_PGD				,	//M6
input			OCP1_4U_CB_PRSNT			,	//T5


//================================================
//=======            OCP2           ==============
//================================================

input			PAL_OCP2_HP_BUTTON_N		,	//E15

output			PAL_UART4_OCP2_TXD			,	//N3
input			PAL_UART4_OCP2_RXD			,	//F12

output			PAL_OCP2_NCSI_EN_N			,	//D5
output			PAL_OCP2_NCSI_CLK_50M		,	//B3

output			PAL_OCP2_SS_CLK				,	//A1
output			PAL_OCP2_SS_LD_N			,	//E6
output			PAL_OCP2_SS_DATA_IN			,	//B2
input			PAL_OCP2_SS_DATA_OUT		,	//A2

input			PAL_OCP2_PWRGD				,	//P8
input			MB_CB_MCIO_OCP2_1_N			,	//W12
output			PAL_OCP2_SMRST_N			,	//T13


//================================================
//=======         CPU JTAG          ==============
//================================================

output			PAL_CPU_TCK					,	//G5
output			PAL_CPU_TMS					,	//F4
output			PAL_CPU_TRSTN				,	//G4

output			PAL_CPU0_DIE0_TDI			,	//G6
input			PAL_CPU0_DIE1_TDO			,	//C2

output			PAL_CPU0_DIE2_TDI			,	//H7
input			PAL_CPU1_DIE3_TDO			,	//J1

output			PAL_CPU1_DIE0_TDI			,	//G3
input			PAL_CPU1_DIE1_TDO			,	//E1

output			PAL_CPU1_DIE2_TDI			,	//H3
input			PAL_CPU0_DIE3_TDO			,	//J6


//================================================
//=======         BP Signals        ==============
//================================================

input			PAL_BP8_PRSNT_N				,	//Y5
input			PAL_BP8_AUX_PG				,	//W4

input			PAL_BP7_CPU_1P2P			,	//G14
input			PAL_BP7_AUX_PG				,	//G13

input			PAL_BP6_PRSNT_N				,	//N5
input			PAL_BP6_CPU_1P2P			,	//N6
input			PAL_BP6_AUX_PG				,	//Y1

input			PAL_BP5_PRSNT_N				,	//W2
input			PAL_BP5_CPU_1P2P			,	//B17
input			PAL_BP5_AUX_PG				,	//A6

input			PAL_BP4_CPU_1P2P			,	//G19
input			PAL_BP4_AUX_PG				,	//F17

input			PAL_BP3_CPU_1P2P			,	//U9
input			PAL_BP3_AUX_PG				,	//K19

input			PAL_BP2_CPU_1P2P			,	//Y2
input			PAL_BP2_AUX_PG				,	//V3

input			PAL_BP1_PRSNT_N				,	//R3
input			PAL_BP1_CPU_1P2P			,	//U2
input			PAL_BP1_AUX_PG				,	//R2



//================================================
//=======        M.2 Signals        ==============
//================================================

input			M2_0_PRSNT_N				,	//B7, PAL_M2_0_PRSNT_N, 0: PRESENT, 1: NO PRESENT
input			M2_1_PRSNT_N				,	//B6, PAL_M2_1_PRSNT_N, 0: PRESENT, 1: NO PRESENT

output			PAL_M2_PWR_EN				,	//B8

input			M2_0_PEDET					,	//N20, PAL_M2_0_SEL_LV33_R, 0: SATA, 1: PCIE
input			M2_1_PEDET					,	//F14, PAL_M2_1_SEL_R, 0: SATA, 1: PCIE

output			M2_0_SW_SEL					,	//C10, pcie mux/demux switch select, 0: PCIE, 1: SATA
output			M2_1_SW_SEL					,	//D7, pcie mux/demux switch select, 0: PCIE, 1: SATA


//================================================
//=======        LS7A Signals       ==============
//================================================

input			LS7A_BEEP					,	//V17
input			LS7A_SATA_LED_N				,	//Y13
input			PAL_LS7A_ACPI_INTN0			,	//G8

input			PAL_LS7A_UART0_TXD			,	//B5
output			PAL_LS7A_UART0_RXD			,	//P3

output			PAL_LS7A_ACPI_GPIO00		,	//D18
output			PAL_LS7A_ACPI_GPIO01		,	//F16
output			PAL_LS7A_ACPI_GPIO02		,	//G20
output			PAL_LS7A_ACPI_GPIO03		,	//E19


//================================================
//=======         4U Signals        ==============
//================================================

output			EN_P12V_DPU_4U_SW			,	//R16, 4U_SW_P12V_DPU_PWR_EN

output			MCIO1_CLK_4U_SW_AUX			,	//R13, 4U_SW_AUX_MCIO1_CLK_R
output			MCIO1_LD_4U_SW_AUX			,	//P12, 4U_SW_AUX_MCIO1_LD_R
output			MCIO1_DATAIN_4U_AUX			,	//P13, 4U_AUX_MCIO1_DATAIN_R

output			MCIO2_CLK_4U_SW_AUX			,	//R10, 4U_SW_AUX_MCIO2_CLK_R
output			MCIO2_LD_4U_SW_AUX			,	//P16, 4U_SW_AUX_MCIO2_LD_R
input			MCIO2_DATAIN_4U_AUX			,	//R8, 4U_AUX_MCIO2_DATAIN_R

output			SGPIO_CLK_4U_SW				,	//P9, 4U_SW_SGPIO_CLK_R
output			SGPIO_LD_4U_FAN				,	//W5, 4U_FAN_SGPIO_LD_R
output			SGPIO_MR_N_4U_SW			,	//P17, 4U_SW_SGPIO_MR_N
input			SGPIO_DATA_4U_SW			,	//R7, 4U_SW_SGPIO_DATA_R


//================================================
//=======        MCIO Signals       ==============
//================================================

output			MCIO_PWR_EN0				,	//M20
output			MCIO_PWR_EN1				,	//J14
output			MCIO_PWR_EN2				,	//H19
output			MCIO_PWR_EN3				,	//F19
output			MCIO_PWR_EN4				,	//P18
output			MCIO_PWR_EN5				,	//T4
output			MCIO_PWR_EN6				,	//U4
output			MCIO_PWR_EN7				,	//W20
output			MCIO_PWR_EN8				,	//W9
output			MCIO_PWR_EN9				,	//U11
output			MCIO_PWR_EN10				,	//T11

output			MCIO11_RISER1_PERST2_N		,	//M16
output			MCIO15_RISER2_PERST2_N		,	//V13


//================================================
//=======       RISER Signals       ==============
//================================================

output			CPU0_RISER1_9548_RST_N		,	//T16
output			CPU1_RISER2_9548_RST_N		,	//U17

input			PAL_RISER1_PRSNT_N			,	//T18
input			MB_CB_RISER1_PRSNT0_N		,	//N16

input			PAL_RISER2_PRSNT_N			,	//V15
input			MB_CB_RISER2_PRSNT0_N		,	//V12

output			PAL_RISER1_SELECT			,	//M18
output			PAL_RISER1_SS_CLK			,	//L20
output			PAL_RISER1_SS_LD_N			,	//L19
output			PAL_RISER1_SWITCH_EN		,	//L17
input			PAL_RISER1_WIDTH			,	//F18
input			PAL_RISER1_MODE				,	//E17

output			PAL_RISER2_SELECT			,	//Y12
output			PAL_RISER2_SS_CLK			,	//T12
output			PAL_RISER2_SS_LD_N			,	//U12
output			PAL_RISER2_SWITCH_EN		,	//Y14
input			PAL_RISER2_WIDTH			,	//T1
input			PAL_RISER2_MODE				,	//R1

input			PAL_RISER4_PWR_PG			,	//C8


//================================================
//=======        165 Signals        ==============
//================================================

output			PVT_SS_CLK					,	//Y4
output			PVT_SS_LD_N					,	//R9
input			PVT_SS_DATI					,	//V4

output			PVT_SS_CLK_1				,	//D19
output			PVT_SS_LD_N_1				,	//C19
input			PVT_SS_DATI_1				,	//G17

output			PVT_SS_CLK_BP				,	//P6
output			PVT_SS_LD_BP_N				,	//T2
input			PVT_SS_DATI_BP				,	//V8


//================================================
//=======        UART Signals       ==============
//================================================

input			C0D0_UART0_TX				,	//D1
output			C0D0_UART0_RX				,	//E2

input			C0D3_UART0_TX				,	//K7
output			C0D3_UART0_RX				,	//K6

input			C1D0_UART0_TX				,	//G1
output			C1D0_UART0_RX				,	//F3

input			C1D3_UART0_TX				,	//H6
output			C1D3_UART0_RX				,	//K5

output			PAL_UART_LCD_TX				,	//J18
input			PAL_UART_LCD_RX				,	//H14

output			UART0_CPU_LOG_TX			,	//C12
input			UART0_CPU_LOG_RX			,	//G10

output			JACK_CPU0_UART0_TX			,	//W13
input			JACK_CPU0_UART0_RX			,	//U14

output			JACK_CPU1_UART0_TX			,	//W15
input			JACK_CPU1_UART0_RX			,	//R15

output			R_EAR_CPU0_UART1_TX			,	//R5
input			R_EAR_CPU0_UART1_RX			,	//T8

output			RSVD_UART_TX				,	//W3
input			RSVD_UART_RX				,	//U6

input			BMC_DEBUG_UART5_TX			,	//K18, UART2_PAL_OCP_TX	
output			BMC_DEBUG_UART5_RX			,	//B13, UART2_PAL_OCP_RX

input			DSD_UART_PRSNT_N			,	//G11


//================================================
//=======       Reset Signals       ==============
//================================================

output			RST_I2C1_MUX_N				,	//F13
output			RST_I2C3_MUX_N				,	//A11
output			RST_I2C4_1_MUX_N			,	//T19
output			RST_I2C4_2_MUX_N			,	//M19
output			RST_I2C5_MUX_N				,	//W1
output			RST_I2C8_MUX_N				,	//K16
output			RST_I2C11_MUX_N				,	//D6
output			RST_I2C15_MUX_N				,	//P4
output			RST_I2C_BMC_9548_MUX_N		,	//A5
output			RST_N_USB20_REDRIVER		,	//Y19


//================================================
//=======       SATA Signals        ==============
//================================================

input			SLIMSAS_PRSNT_N				,	//U18
output			SATA_SCLOCK					,	//U10
output			SATA_SLOAD					,	//R17
output			SATA_SDATAOUT				,	//T17
input			SATA_BACKPLANE_TYPE			,	//U15


//================================================
//=======       Other Signals       ==============
//================================================

input			PAL_RTC_INTB				,	//P14
input			DIMM_SNS_ALERT				,	//V19
input			DIMM_F_SNS_ALERT			,	//R14
input			FAN_SNS_ALERT				,	//T6
input			FRONT_BP_SNS_ALERT			,	//Y7
input			P12V_SNS_ALERT				,	//W7
input			P12V_STBY_SNS_ALERT			,	//P7
input			CPU1_VIN_SNS_ALERT			,	//Y10
input			CPU0_VIN_SNS_ALERT			,	//R12

input			PAL_TMP1_ALERT_N			,	//L16
input			PAL_TMP2_ALERT_N			,	//Y8
input			PAL_TMP3_ALERT_N			,	//M7

input			PAL_GPU1_EFUSE_OC			,	//V20
input			PAL_GPU2_EFUSE_OC			,	//U20
input			PAL_GPU3_EFUSE_OC			,	//W10
input			PAL_GPU4_EFUSE_OC			,	//V16

input			CHASSIS_ID0_N				,	//V1
input			CHASSIS_ID1_N				,	//V2
output			CHASI_INTRUSION_N			,	//G16

input			LEAKAGE_PRSNT1_N			,	//Y6
output			LEAKAGE_DET1_DO_N			,	//Y15
output			BREAK_DET1_DO_N				,	//W6

input			LEFTEAR_CABLE_ID			,	//T3
output			LEAR_USB3_1_EN				,	//B1
output			LEAR_USB3_2_EN				,	//P5

output			PAL_CPU0_I3C_SPD_SEL		,	//P11
output			PAL_CPU1_I3C_SPD_SEL		,	//W14

input			PAL_CPU0_VR_PMALT_UPD		,	//N4
input			PAL_CPU1_VR_PMALT_UPD		,	//R4

output			PAL_LED_NIC_ACT				,	//Y9
output			PAL_LED_HEL_GR				,	//P10
output			PAL_LED_HEL_RED				,	//V10

input			PAL_LCD_CARD_IN				,	//N18
input			USB2_LCD_ALERT				,	//R11
output			USB2_LCD_EN					,	//T14

input			PAL_PGD_P12V_DROOP			,	//A10
input			PAL_PGD_P12V_STBY_DROOP		,	//F8

output			PAL_SPI_SWITCH_EN			,	//R19
output			PAL_SPI_SELECT				,	//T20

output			PAL_USB2_L_REDRIVER_EN		,	//J16
output			USB2_SW2_SEL				,	//A3

input			VGA2_OC_ALERT				,	//T9
input			FRONT_VGA_CABLE_PRSNT_N		,	//U5

input			NODE_TYPE					,	//U19
input			PAL_TPM_PRSNT_N				,	//T7
output			PAL_TEST_BAT_EN				,	//C18





input			CLK25M_PAL2_IN					//U1

);



/************************************************************** 
 **************     sys clk & sys rstn       ******************
 **************************************************************/

wire			w_sys_clk					;
wire			w_sys_rst_n					;

assign			w_sys_clk		=		CLK25M_PAL2_IN		;

global_rst#(
	.C_RESET_TIMER_NUM(25*1000*10)	)
global_rst_i0(
	.clk	(w_sys_clk)	,
	.rst_n	(w_sys_rst_n)
);



/************************************************************** 
 **************          input sync          ******************
 **************************************************************/

reg		[1:0]	r_c0d0_uart0_tx_sync			;	//C0D0_UART0_TX
reg		[1:0]	r_jack_cpu0_urat0_rx_sync		;	//JACK_CPU0_UART0_RX
reg		[1:0]	r_rsvd_uart_rx_sync				;	//RSVD_UART_RX
reg		[1:0]	r_m2_0_prsnt_n_sync				;	//M2_0_PRSNT_N
reg		[1:0]	r_m2_1_prsnt_n_sync				;	//M2_1_PRSNT_N
reg		[1:0]	r_m2_0_pedet_sync				;	//M2_0_PEDET
reg		[1:0]	r_m2_1_pedet_sync				;	//M2_1_PEDET
reg		[1:0]	r_bmc_debug_uart5_tx_sync		;	//BMC_DEBUG_UART5_TX
reg		[1:0]	r_fp_vga_prsnt_n_sync			;	//FRONT_VGA_CABLE_PRSNT_N
reg		[1:0]	r_fp_r_ear_cpu0_uart0_rx_sync	;	//R_EAR_CPU0_UART1_RX
reg		[1:0]	r_pal_bmc_dbg_uart1_rx_sync		;	//PAL_BMC_DBG_UART1_RX


always @ (posedge w_sys_clk) begin
	
	
	r_c0d0_uart0_tx_sync			<=	{r_c0d0_uart0_tx_sync[0],C0D0_UART0_TX}					;
	r_jack_cpu0_urat0_rx_sync		<=	{r_jack_cpu0_urat0_rx_sync[0],JACK_CPU0_UART0_RX}		;
	r_rsvd_uart_rx_sync				<=	{r_rsvd_uart_rx_sync[0],RSVD_UART_RX}					;
	r_m2_0_prsnt_n_sync				<=	{r_m2_0_prsnt_n_sync[0],M2_0_PRSNT_N}					;
	r_m2_1_prsnt_n_sync				<=	{r_m2_1_prsnt_n_sync[0],M2_1_PRSNT_N}					;
	r_m2_0_pedet_sync				<=	{r_m2_0_pedet_sync[0],M2_0_PEDET}						;
	r_m2_1_pedet_sync				<=	{r_m2_1_pedet_sync[0],M2_1_PEDET}						;
	r_bmc_debug_uart5_tx_sync		<=	{r_bmc_debug_uart5_tx_sync[0],BMC_DEBUG_UART5_TX}		;
	r_fp_vga_prsnt_n_sync			<=	{r_fp_vga_prsnt_n_sync[0],FRONT_VGA_CABLE_PRSNT_N}		;
	r_fp_r_ear_cpu0_uart0_rx_sync	<=	{r_fp_r_ear_cpu0_uart0_rx_sync[0],R_EAR_CPU0_UART1_RX}		;
	r_pal_bmc_dbg_uart1_rx_sync		<=	{r_pal_bmc_dbg_uart1_rx_sync[0],PAL_BMC_DBG_UART1_RX}		;
	
	
end  




/************************************************************** 
 **************          sgpiom inst          *****************
 **************************************************************/

//CPLD_S TO CMU_CPLD
wire  [95:0]  w_sgpiom0_txdata ;

assign  w_sgpiom0_txdata[95:92]  = 4'b1010 ;

assign  w_sgpiom0_txdata[91:88]  = 4'b0 ;
assign  w_sgpiom0_txdata[87:80]  = 8'b0 ;
assign  w_sgpiom0_txdata[79:72]  = 8'b0 ;
assign  w_sgpiom0_txdata[71:64]  = 8'b0 ;
assign  w_sgpiom0_txdata[63:56]  = 8'b0 ;
assign  w_sgpiom0_txdata[55:48]  = 8'b0 ;
assign  w_sgpiom0_txdata[47:40]  = 8'b0 ;
assign  w_sgpiom0_txdata[39:32]  = 8'b0 ;
assign  w_sgpiom0_txdata[31:24]  = 8'b0 ;
assign  w_sgpiom0_txdata[23:16]  = 8'b0 ;

assign  w_sgpiom0_txdata[15]  = 1'b0 ;
assign  w_sgpiom0_txdata[14]  = 1'b0 ;
assign  w_sgpiom0_txdata[13]  = r_fp_vga_prsnt_n_sync[1] ;
assign  w_sgpiom0_txdata[12]  = 1'b1 ;
assign  w_sgpiom0_txdata[11]  = 1'b1 ;
assign  w_sgpiom0_txdata[10]  = 1'b0 ;
assign  w_sgpiom0_txdata[9]   = 1'b0 ;
assign  w_sgpiom0_txdata[8]   = 1'b0 ;

assign  w_sgpiom0_txdata[7]   = 1'b0 ;
assign  w_sgpiom0_txdata[6]   = 1'b0 ;
assign  w_sgpiom0_txdata[5]   = 1'b0 ;
assign  w_sgpiom0_txdata[4]   = 1'b1 ;

assign  w_sgpiom0_txdata[3:0]   = 4'b0101 ;



wire [95:0] w_sgpiom0_rxdata ;
sgpiom_le # (
	.DATA_WIDTH(96 )
)
sgpiom_inst0(
	.clk     (w_sys_clk           ),
	.rst_n   (w_sys_rst_n         ),
	.start   (1'b1                ),
	.tx_done (     ),
	.sclock  (PAL_BMC_SS_CLK      ),
	.sload   (PAL_BMC_SS_LOAD_N   ),
	.sdataout(PAL_BMC_SS_DATA_OUT ),
	.sdatain (PAL_BMC_SS_DATA_IN  ),
	.tx_data (w_sgpiom0_txdata    ),
	.rx_data (w_sgpiom0_rxdata    )
);




//Read 74lv165 data      
wire [39:0] w_sgpiom1_rxdata  ;

sgpiom # (
	.DATA_WIDTH(40 )
)
sgpiom_inst1(
    .clk     (w_sys_clk         ),
    .rst_n   (w_sys_rst_n       ),
    .start   (1'b1              ),
    .tx_done (                  ),
    .sclock  (PVT_SS_CLK_1      ),
    .sload   (PVT_SS_LD_N_1     ),
    .sdataout(                  ),
    .sdatain (PVT_SS_DATI_1     ),
    .tx_data (                  ),
    .rx_data (w_sgpiom1_rxdata )
);


//Read 74lv165 data  
wire	[23:0]	w_sgpiom2_rxdata	;

sgpiom # (
	.DATA_WIDTH(24 )
)
sgpiom_inst2(
    .clk     (w_sys_clk         ),
    .rst_n   (w_sys_rst_n       ),
    .start   (1'b1              ),
    .tx_done ( ),
    .sclock  (PVT_SS_CLK_BP     ),
    .sload   (PVT_SS_LD_BP_N    ),
    .sdataout( ),
    .sdatain (PVT_SS_DATI_BP    ),
    .tx_data ( ),
    .rx_data (w_sgpiom2_rxdata ) 
);


wire w_fan1_prsnt_n ;
wire w_fan2_prsnt_n ;
wire w_fan3_prsnt_n ;
wire w_fan4_prsnt_n ;
wire w_fan5_prsnt_n ;
wire w_fan6_prsnt_n ;
wire w_fan7_prsnt_n ;
wire w_fan8_prsnt_n ;

assign  w_fan1_prsnt_n  = w_sgpiom2_rxdata[23] ;
assign  w_fan2_prsnt_n  = w_sgpiom2_rxdata[22] ;
assign  w_fan3_prsnt_n  = w_sgpiom2_rxdata[21] ;
assign  w_fan4_prsnt_n  = w_sgpiom2_rxdata[20] ;
assign  w_fan5_prsnt_n  = w_sgpiom2_rxdata[19] ;
assign  w_fan6_prsnt_n  = w_sgpiom2_rxdata[18] ;
assign  w_fan7_prsnt_n  = w_sgpiom2_rxdata[17] ;
assign  w_fan8_prsnt_n  = w_sgpiom2_rxdata[16] ;



//Read 74lv165 data  
wire	[7:0]	w_sgpiom3_rxdata	;

sgpiom # (
	.DATA_WIDTH(8 )
)
sgpiom_inst3(
    .clk     (w_sys_clk         ),
    .rst_n   (w_sys_rst_n       ),
    .start   (1'b1              ),
    .tx_done ( ),
    .sclock  (PVT_SS_CLK     ),
    .sload   (PVT_SS_LD_N    ),
    .sdataout( ),
    .sdatain (PVT_SS_DATI    ),
    .tx_data ( ),
    .rx_data (w_sgpiom3_rxdata ) 
);


//OCP1 SGPIO
wire	[31:0]	w_sgpiom4_rxdata	;

sgpiom # (
	.DATA_WIDTH(32 )
)
sgpiom_inst4(
    .clk     (w_sys_clk         ),
    .rst_n   (w_sys_rst_n       ),
    .start   (1'b1              ),
    .tx_done ( ),
    .sclock  (PAL_OCP1_SS_CLK     ),
    .sload   (PAL_OCP1_SS_LD_N    ),
    .sdataout( ),
    .sdatain (PAL_OCP1_SS_DATA_IN    ),
    .tx_data ( ),
    .rx_data (w_sgpiom4_rxdata ) 
);

/************************************************************** 
 **************          SGPIO_s inst          ******************
 **************************************************************/
//CPLD_M_S translation 
//wire [95:0] w_sgpio_s_txdata ;
//wire [95:0] w_sgpio_s_rxdata ;
//reg  [95:0] r_sgpio_s_rxdata ;
//sgpio_s sgpio_s_inst0(
    //.rst_n   (w_sys_rst_n         ),
    //.tx_en   (1'b1                ),
    //.tx_done (sgpio_s_tx_done     ),
    //.rx_done (sgpio_s_rx_done     ),
    //.sclock  (CPLD_M_S_SGPIO_CLK  ),
    //.sload   (CPLD_M_S_SGPIO_LD_N ),
    //.sdataout(CPLD_M_S_SGPIO_MOSI ),
    //.sdatain (CPLD_M_S_SGPIO_MISO ),
    //.tx_data (w_sgpio_s_txdata    ),
    //.rx_data (w_sgpio_s_rxdata    )
//);

wire [95:0] w_sgpios0_txdata ;
wire [95:0] w_sgpios0_rxdata ;
sgpios#(
	.DATA_WIDTH(96 )
) 
sgpios_inst0(
    .rst_n   (w_sys_rst_n         ),
    .sclock  (CPLD_M_S_SGPIO_CLK  ),
    .sload   (CPLD_M_S_SGPIO_LD_N ),
    .sdataout(CPLD_M_S_SGPIO_MOSI ),
    .sdatain (CPLD_M_S_SGPIO_MISO ),
    .tx_data (w_sgpios0_txdata    ),
    .rx_data (w_sgpios0_rxdata    )
);

reg		r_ls7a_acpi_s3_n ;
reg		r_pg_p1v8_cpu0 ;
reg		r_pg_p1v8_cpu1 ;
reg		r_rom_mux_bios_bmc_sel;
reg		r_rom_mux_bios_bmc_en ;
reg		r_bmc_dimm_spd_en ;
reg		[1:0] r_ncsi_sel ;
reg		r_sys_health_caution ;
reg		r_sys_health_critical ;
reg		r_sys_health_pre_alarm ;

always @ (posedge w_sys_clk) begin
	if (!w_sys_rst_n) begin
		r_ls7a_acpi_s3_n <= 1'b0 ;
		r_pg_p1v8_cpu0   <= 1'b0 ;
		r_pg_p1v8_cpu1   <= 1'b0 ;
		r_rom_mux_bios_bmc_sel   <= 1'b0 ;
		r_rom_mux_bios_bmc_en    <= 1'b0 ;
		r_bmc_dimm_spd_en        <= 1'b0 ;
		r_ncsi_sel               <= 2'b0 ;
	end 
	else if ((w_sgpios0_rxdata[95:92] == 4'b1010) && (w_sgpios0_rxdata[3:0] == 4'b0101) ) begin
		r_ls7a_acpi_s3_n <= w_sgpios0_rxdata[4] ;
		r_pg_p1v8_cpu0   <= w_sgpios0_rxdata[5] ;
		r_pg_p1v8_cpu1   <= w_sgpios0_rxdata[6] ;
		r_rom_mux_bios_bmc_sel <= w_sgpios0_rxdata[7] ;
		r_rom_mux_bios_bmc_en  <= w_sgpios0_rxdata[8] ;
		r_bmc_dimm_spd_en      <= w_sgpios0_rxdata[9] ;
		r_ncsi_sel             <= w_sgpios0_rxdata[11:10] ;
		r_sys_health_caution   <= w_sgpios0_rxdata[12] ;
		r_sys_health_critical  <= w_sgpios0_rxdata[13] ;
		r_sys_health_pre_alarm <= w_sgpios0_rxdata[14] ;
	end 
	else begin
		r_ls7a_acpi_s3_n <= r_ls7a_acpi_s3_n ;
		r_pg_p1v8_cpu0   <= r_pg_p1v8_cpu0 ;
		r_pg_p1v8_cpu1   <= r_pg_p1v8_cpu1 ;
		r_rom_mux_bios_bmc_en   <= r_rom_mux_bios_bmc_en ;
		r_rom_mux_bios_bmc_sel  <= r_rom_mux_bios_bmc_sel ;
		r_bmc_dimm_spd_en       <= r_bmc_dimm_spd_en ;
		r_ncsi_sel              <= r_ncsi_sel ;
		r_sys_health_caution    <= r_sys_health_caution ;
		r_sys_health_critical   <= r_sys_health_critical ;
		r_sys_health_pre_alarm  <= r_sys_health_pre_alarm ;
	end 
end 



assign  w_sgpios0_txdata[95:92] = 4'b1010 ;

assign  w_sgpios0_txdata[91] = w_fan8_prsnt_n ;
assign  w_sgpios0_txdata[90] = w_fan7_prsnt_n ;
assign  w_sgpios0_txdata[89] = w_fan6_prsnt_n ;
assign  w_sgpios0_txdata[88] = w_fan5_prsnt_n ;
assign  w_sgpios0_txdata[87] = w_fan4_prsnt_n ;
assign  w_sgpios0_txdata[86] = w_fan3_prsnt_n ;
assign  w_sgpios0_txdata[85] = w_fan2_prsnt_n ;
assign  w_sgpios0_txdata[84] = w_fan1_prsnt_n ;

assign  w_sgpios0_txdata[83:44] = 40'b0 ;
assign  w_sgpios0_txdata[43:36] = w_sgpiom1_rxdata[39:32] ;
assign  w_sgpios0_txdata[35:28] = w_sgpiom1_rxdata[31:24] ;
assign  w_sgpios0_txdata[27:20] = w_sgpiom1_rxdata[23:16] ;
assign  w_sgpios0_txdata[19:12] = w_sgpiom1_rxdata[15:8] ;
assign  w_sgpios0_txdata[11:4] = w_sgpiom1_rxdata[7:0] ;
assign  w_sgpios0_txdata[3:0] = 4'b0101 ;



/************************************************************** 
 **************         uart_tx inst         ******************
 **************************************************************/

//wire  w_rsvd_uart_tx	;
//wire  uart_clk			;
//reg   [7:0] r_uart_tx  ;
//wire  w_uart_tx_done    ;

//baud_gen baud_gen_i0(
	//.clk	(w_sys_clk		),
	//.rst_n	(w_sys_rst_n	),
	//.tick	(uart_clk		)
//);

//uart_tx uart_tx_i0(
	//.clk		(uart_clk		),
	//.rst_n		(w_sys_rst_n	),
	//.tx_start	(1'b1			),
	//.tx_data	(w_sgpiom1_rxdata[7:0]	),
	//.tx_done	(w_uart_tx_done	),
	//.tx_out		(w_rsvd_uart_tx	)
	
	
//);

//assign 	RSVD_UART_TX	= w_rsvd_uart_tx				;




/************************************************************** 
 **************              NCSI            ******************
 **************************************************************/
 
wire w_ncsi_clk_out ;
xo3lf_pll ncsi_clk_inst0(
	.CLKI(w_sys_clk), 
	.CLKOP(w_ncsi_clk_out)
);

assign		PAL_BMC_NCSI_CLK_50M	=	w_ncsi_clk_out	;
assign		PAL_OCP1_NCSI_CLK_50M	=	r_ncsi_sel== 2'b01 ? w_ncsi_clk_out : 1'b0	;
assign		PAL_OCP2_NCSI_CLK_50M	=	r_ncsi_sel== 2'b10 ? w_ncsi_clk_out : 1'b0	;
assign		PAL_OCP_NCSI_CLK_50M	=	r_ncsi_sel== 2'b11 ? w_ncsi_clk_out : 1'b0	;

assign		PAL_OCP1_NCSI_EN_N		=	r_ncsi_sel== 2'b01 ? 1'b0 : 1'b1 ;
assign		PAL_OCP2_NCSI_EN_N		=	r_ncsi_sel== 2'b10 ? 1'b0 : 1'b1 ;
assign		PAL_OCP_NCSI_SW_EN_N	=	r_ncsi_sel== 2'b11 ? 1'b0 : 1'b1 ;








/************************************************************** 
 **************             Others           ******************
 **************************************************************/

assign		PAL_LOM_FAN_ON_AUX		=	1'bz 	;


assign		BMC_RESERVE_0			=	1'bz 	;
assign		BMC_RESERVE_1			=	1'bz 	;
assign		BMC_RESERVE_2			=	1'bz 	;
assign		BMC_RESERVE_4			=	1'bz 	;
assign		BMC_RESERVE_5			=	1'bz 	;
assign		BMC_RESERVE_6			=	1'bz 	;
assign		BMC_RESERVE_7			=	1'bz 	;
assign		BMC_RESERVE_8			=	1'bz 	;
assign		BMC_RESERVE_9			=	1'bz 	;
assign		BMC_RESERVE_10			=	1'bz 	;
assign		BMC_RESERVE_11			=	1'bz 	;
assign		BMC_RESERVE_12			=	1'bz 	;
assign		BMC_RESERVE_13			=	1'bz 	;
assign		BMC_RESERVE_14			=	1'bz 	;
assign		BMC_RESERVE_15			=	1'bz 	;
assign		BMC_RESERVE_16			=	1'bz 	;
assign		BMC_RESERVE_17			=	1'bz 	;
assign		BMC_RESERVE_18			=	1'bz 	;
assign		BMC_RESERVE_19			=	1'bz 	;

assign		PAL_BMC_UART1_RX		=	1'bz 	;
//assign		PAL_BMC_UART4_RX		=	1'bz 	;
assign		CPU0_BMC_UART1_RX		=	1'bz 	;

assign		BMC_I2C3_PAL_S_SDA		=	1'bz 	;



assign		C0D01_NMIN				=	1'bz 	;
assign		C0D23_NMIN				=	1'bz 	;
assign		C1D01_NMIN				=	1'bz 	;
assign		C1D23_NMIN				=	1'bz 	;

assign		C0D0_GPIO4				=	1'bz 	;
assign		C0D0_GPIO5				=	1'bz 	;
assign		C0D1_GPIO4				=	1'bz 	;
assign		C0D1_GPIO5				=	1'bz 	;
assign		C0D2_GPIO4				=	1'bz 	;
assign		C0D2_GPIO5				=	1'bz 	;
assign		C0D3_GPIO4				=	1'bz 	;
assign		C0D3_GPIO5				=	1'bz 	;

assign		C1D0_GPIO4				=	1'bz 	;
assign		C1D0_GPIO5				=	1'bz 	;
assign		C1D1_GPIO4				=	1'bz 	;
assign		C1D1_GPIO5				=	1'bz 	;
assign		C1D2_GPIO4				=	1'bz 	;
assign		C1D2_GPIO5				=	1'bz 	;
assign		C1D3_GPIO4				=	1'bz 	;
assign		C1D3_GPIO5				=	1'bz 	;

assign		C0D1_I2C1_SDA_LV33		=	1'bz 	;
assign		C1D1_I2C1_SDA_LV33		=	1'bz 	;


assign		CPU_MCIO0_GPU_THROTTLE_N	=	1'bz 	;
assign		CPU_MCIO1_GPU_THROTTLE_N	=	1'bz 	;
assign		CPU_MCIO2_GPU_THROTTLE_N	=	1'bz 	;
assign		CPU_MCIO3_GPU_THROTTLE_N	=	1'bz 	;
assign		CPU_MCIO4_GPU_THROTTLE_N	=	1'bz 	;
assign		CPU_MCIO5_GPU_THROTTLE_N	=	1'bz 	;
assign		CPU_MCIO6_GPU_THROTTLE_N	=	1'bz 	;
assign		CPU_MCIO7_GPU_THROTTLE_N	=	1'bz 	;
assign		CPU_MCIO8_GPU_THROTTLE_N	=	1'bz 	;
assign		CPU_MCIO9_GPU_THROTTLE_N	=	1'bz 	;
assign		CPU_MCIO10_GPU_THROTTLE_N	=	1'bz 	;

assign		PAL_THROTTLE_RISER1		=	1'bz 	;
assign		PAL_THROTTLE_RISER2		=	1'bz 	;


//assign		CPLD_M_S_SGPIO_MISO		=	1'bz 	;

assign		PAL_UART4_OCP_DEBUG_TX	=	1'bz 	;
assign		OCP_SS_4U_CLK			=	1'bz 	;
assign		OCP_SS_4U_LD_N			=	1'bz 	;




assign		OCP1_UART_TX			=	1'bz 	;


assign		PAL_UART4_OCP2_TXD		=	1'bz 	;
assign		PAL_OCP2_SS_CLK			=	1'bz 	;
assign		PAL_OCP2_SS_LD_N		=	1'bz 	;
assign		PAL_OCP2_SS_DATA_IN		=	1'bz 	;
assign		PAL_OCP2_SMRST_N		=	1'bz 	;


assign		PAL_CPU_TCK				=	1'bz 	;
assign		PAL_CPU_TMS				=	1'bz 	;
assign		PAL_CPU_TRSTN			=	1'bz 	;
assign		PAL_CPU0_DIE0_TDI		=	1'bz 	;
assign		PAL_CPU0_DIE2_TDI		=	1'bz 	;
assign		PAL_CPU1_DIE0_TDI		=	1'bz 	;
assign		PAL_CPU1_DIE2_TDI		=	1'bz 	;

assign		PAL_M2_PWR_EN			=	r_ls7a_acpi_s3_n ? ~(r_m2_0_prsnt_n_sync[1] && r_m2_1_prsnt_n_sync[1]) : 1'b0 ;
assign		M2_0_SW_SEL				=	~r_m2_0_pedet_sync[1]		;
assign		M2_1_SW_SEL				=	~r_m2_1_pedet_sync[1]		;

assign		PAL_LS7A_UART0_RXD		=	1'bz 	;
assign		PAL_LS7A_ACPI_GPIO00	=	1'bz 	;
assign		PAL_LS7A_ACPI_GPIO01	=	1'bz 	;
assign		PAL_LS7A_ACPI_GPIO02	=	1'bz 	;
assign		PAL_LS7A_ACPI_GPIO03	=	1'bz 	;

assign		EN_P12V_DPU_4U_SW		=	1'bz 	;
assign		MCIO1_CLK_4U_SW_AUX		=	1'bz 	;
assign		MCIO1_LD_4U_SW_AUX		=	1'bz 	;
assign		MCIO1_DATAIN_4U_AUX		=	1'bz 	;
assign		MCIO2_CLK_4U_SW_AUX		=	1'bz 	;
assign		MCIO2_LD_4U_SW_AUX		=	1'bz 	;
assign		SGPIO_CLK_4U_SW			=	1'bz 	;
assign		SGPIO_LD_4U_FAN			=	1'bz 	;
assign		SGPIO_MR_N_4U_SW		=	1'bz 	;

assign		MCIO_PWR_EN0			=	1'bz 	;
assign		MCIO_PWR_EN1			=	1'bz 	;
assign		MCIO_PWR_EN2			=	1'bz 	;
assign		MCIO_PWR_EN3			=	1'bz 	;
assign		MCIO_PWR_EN4			=	1'bz 	;
assign		MCIO_PWR_EN5			=	1'bz 	;
assign		MCIO_PWR_EN6			=	1'bz 	;
assign		MCIO_PWR_EN7			=	1'bz 	;
assign		MCIO_PWR_EN8			=	1'bz 	;
assign		MCIO_PWR_EN9			=	1'bz 	;
assign		MCIO_PWR_EN10			=	1'bz 	;

assign		MCIO11_RISER1_PERST2_N	=	1'bz 	;
assign		MCIO15_RISER2_PERST2_N	=	1'bz 	;

assign		CPU0_RISER1_9548_RST_N	=	1'b1 	;
assign		CPU1_RISER2_9548_RST_N	=	1'b1 	;

assign		PAL_RISER1_SELECT		=	1'bz 	;
assign		PAL_RISER1_SS_CLK		=	1'bz 	;
assign		PAL_RISER1_SS_LD_N		=	1'bz 	;
assign		PAL_RISER1_SWITCH_EN	=	1'bz 	;
assign		PAL_RISER2_SELECT		=	1'bz 	;
assign		PAL_RISER2_SS_CLK		=	1'bz 	;
assign		PAL_RISER2_SS_LD_N		=	1'bz 	;
assign		PAL_RISER2_SWITCH_EN	=	1'bz 	;




assign		JACK_CPU0_UART0_TX		=	r_c0d0_uart0_tx_sync[1] ;
assign		PAL_BMC_UART4_RX		=	r_c0d0_uart0_tx_sync[1] ;
assign		R_EAR_CPU0_UART1_TX		=	r_c0d0_uart0_tx_sync[1] ;
assign		C0D0_UART0_RX			=	(r_pg_p1v8_cpu0 && r_pg_p1v8_cpu1) ? r_jack_cpu0_urat0_rx_sync[1] && PAL_BMC_UART4_TX && r_fp_r_ear_cpu0_uart0_rx_sync[1]	: 1'bz	;

assign 		RSVD_UART_TX			= 	r_bmc_debug_uart5_tx_sync[1] ;
assign 		PAL_BMC_DBG_UART1_TX	= 	r_bmc_debug_uart5_tx_sync[1] ;
assign		BMC_DEBUG_UART5_RX		=	r_rsvd_uart_rx_sync[1] && r_pal_bmc_dbg_uart1_rx_sync[1] ;


assign		C0D3_UART0_RX			=	1'bz 	;
assign		C1D0_UART0_RX			=	1'bz 	;
assign		C1D3_UART0_RX			=	1'bz 	;
assign		PAL_UART_LCD_TX			=	1'bz 	;
assign		UART0_CPU_LOG_TX		=	1'bz 	;
assign		JACK_CPU1_UART0_TX		=	1'bz 	;


assign		RST_I2C1_MUX_N			=	w_sys_rst_n		;
assign		RST_I2C3_MUX_N			=	w_sys_rst_n		;
assign		RST_I2C4_1_MUX_N		=	w_sys_rst_n		;
assign		RST_I2C4_2_MUX_N		=	w_sys_rst_n		;
assign		RST_I2C5_MUX_N			=	w_sys_rst_n		;
assign		RST_I2C8_MUX_N			=	w_sys_rst_n		;
assign		RST_I2C11_MUX_N			=	w_sys_rst_n		;
assign		RST_I2C15_MUX_N			=	w_sys_rst_n		;
assign		RST_I2C_BMC_9548_MUX_N	=	w_sys_rst_n		;
assign		RST_N_USB20_REDRIVER	=	w_sys_rst_n		;

assign		SATA_SCLOCK				=	1'bz 	;
assign		SATA_SLOAD				=	1'bz 	;
assign		SATA_SDATAOUT			=	1'bz 	;

assign		CHASI_INTRUSION_N		=	1'bz 	;
assign		LEAKAGE_DET1_DO_N		=	1'bz 	;
assign		BREAK_DET1_DO_N			=	1'bz 	;
assign		LEAR_USB3_1_EN			=	1'bz 	;
assign		LEAR_USB3_2_EN			=	1'bz 	;
assign		PAL_CPU0_I3C_SPD_SEL	=	r_bmc_dimm_spd_en 	;
assign		PAL_CPU1_I3C_SPD_SEL	=	r_bmc_dimm_spd_en 	;

assign		USB2_LCD_EN	=	1'b1 	;




//Generate 25khz 25% dutycycle pwm
pwm_gen #(
	.INPUT_REFCLK_MHZ(25),
	.GEN_FREQ_KHZ(25)
)
pwm_gen_inst0(
	.clk(w_sys_clk),
	.rst_n(w_sys_rst_n),
	.DutyCycle_P_percent(8'd20),
	.r_pwm_out(w_led_hel_red_pwm)
);

 //Generate 1HZ
freq_gen #(
	.C_CLK_PERIOD_NS(40),
	.C_GEN_FREQ_HZ	(1)			)
freq_gen_1hz(
	.clk		(w_sys_clk		),
	.reset_n	(w_sys_rst_n	),
	.freq_out	(freq_1hz		)
);

//breath led
breath_led breath_led_inst0(
	.clk(w_sys_clk),
	.rst_n(w_sys_rst_n),
	.led_n(led_hel_gr_breath)
);



assign		PAL_LED_NIC_ACT			=	1'b1 	;
assign		PAL_LED_HEL_GR			=	r_sys_health_critical ? 1'b0 : (r_sys_health_caution ? freq_1hz : (r_sys_health_pre_alarm ? led_hel_gr_breath : 1'b1) )	;
assign		PAL_LED_HEL_RED			=	r_sys_health_critical ? freq_1hz : (r_sys_health_caution ? (w_led_hel_red_pwm  && freq_1hz) : 1'b0 )	;

//assign		PAL_LED_HEL_GR			=	1'b1 && freq_1hz	;
//assign		PAL_LED_HEL_GR			=	led_hel_gr_breath	;
//assign		PAL_LED_HEL_RED			=	1'b0 	;
//assign		PAL_LED_HEL_RED			=	w_led_hel_red_pwm  && freq_1hz	;
assign		PAL_SPI_SWITCH_EN		=	r_rom_mux_bios_bmc_en 	;
assign		PAL_SPI_SELECT			=	r_rom_mux_bios_bmc_sel 	;
assign		PAL_USB2_L_REDRIVER_EN	=	1'bz 	;
assign		USB2_SW2_SEL			=	1'bz 	;





assign		FAN_INLET_TACH3		= FAN_FRONT_TACH3 ;
assign		FAN_INLET_TACH4		= FAN_FRONT_TACH4 ;
assign		FAN_OUTLET_TACH1	= FAN_REAR_TACH1 ;
assign		FAN_OUTLET_TACH2	= FAN_REAR_TACH2 ;
assign		FAN_OUTLET_TACH3	= FAN_REAR_TACH3 ;
assign		FAN_OUTLET_TACH4	= FAN_REAR_TACH4 ;



/************************************************************** 
 *****************        IIC Slave          ******************
 **************************************************************/

//IIC FSM
localparam IDLE	= 4'h0;
localparam BMC_IIC_WR	= 4'h1;
localparam LS7A_IIC_WR	= 4'h2;
localparam CLEAR_WR_FLAG_BIT	= 4'h3;



reg	[7:0]	bmc2cpld_state_reg[255:0];


//iic interface variable
//wire [7:0] ls7a_iic_wdata;
//wire [7:0] ls7a_iic_addr;
//wire  ls7a_iic_rw;
//reg  [7:0] ls7a_iic_rdata;
wire [7:0] bmc_iic_wdata;
wire [7:0] bmc_iic_addr;
wire  bmc_iic_rw;
reg  [7:0] bmc_iic_rdata;

reg	wr_flag_bit;


assign		PAL_TEST_BAT_EN			= 	bmc2cpld_state_reg[2][0] ;



//wire wr_sel ;
//assign wr_sel = (ls7a_iic_rw == 1'b0) && (bmc_iic_rw == 1'b0) && 
				//(bmc_iic_addr == 'd1) && (ls7a_iic_addr == 'd1);
////IIC RD
//always @(posedge w_sys_clk ) begin 
    //if(wr_sel)
        //ls7a_iic_rdata <= 8'h01;
    //else
        //ls7a_iic_rdata <= bmc2cpld_state_reg[ls7a_iic_addr]; 
//end

always @(posedge w_sys_clk ) begin 
    bmc_iic_rdata <= bmc2cpld_state_reg[bmc_iic_addr];
end

//IIC WR
reg [3:0] iic_wr_state;
always @(posedge w_sys_clk or negedge w_sys_rst_n )	begin
	if(!w_sys_rst_n) begin
		iic_wr_state <= IDLE;
		wr_flag_bit <= 1'b0;
		bmc2cpld_state_reg[0]  <= 8'h00 ;
		bmc2cpld_state_reg[1]  <= 8'h00 ;
		bmc2cpld_state_reg[2]  <= 8'h00 ;
		bmc2cpld_state_reg[3]  <= 8'h00 ;
		bmc2cpld_state_reg[4]  <= 8'h40 ;
		bmc2cpld_state_reg[5]  <= 8'h00 ;
		bmc2cpld_state_reg[6]  <= 8'h00 ;
		bmc2cpld_state_reg[7]  <= 8'h00 ;
		bmc2cpld_state_reg[8]  <= 8'h00 ;
		bmc2cpld_state_reg[9]  <= 8'h00 ;
		bmc2cpld_state_reg[10]  <= 8'h00 ;
		bmc2cpld_state_reg[11]  <= 8'h00 ;
		bmc2cpld_state_reg[12]  <= 8'h0c ;
		bmc2cpld_state_reg[13]  <= 8'h0d ;
		bmc2cpld_state_reg[14]  <= 8'h0e ;
		bmc2cpld_state_reg[15]  <= 8'h0f ;
		bmc2cpld_state_reg[16]  <= 8'h00 ;
		bmc2cpld_state_reg[17]  <= 8'h11 ;
		bmc2cpld_state_reg[18]  <= 8'h12 ;
		bmc2cpld_state_reg[19]  <= 8'h13 ;
		bmc2cpld_state_reg[20]  <= 8'h14 ;
		bmc2cpld_state_reg[21]  <= 8'h15 ;
		bmc2cpld_state_reg[22]  <= 8'h16 ;
		bmc2cpld_state_reg[23]  <= 8'h17 ;
		bmc2cpld_state_reg[24]  <= 8'h18 ;
		bmc2cpld_state_reg[25]  <= 8'h19 ;
		bmc2cpld_state_reg[26]  <= 8'h1a ;
		bmc2cpld_state_reg[27]  <= 8'h1b ;
		bmc2cpld_state_reg[28]  <= 8'h1c ;
		bmc2cpld_state_reg[29]  <= 8'h1d ;
		bmc2cpld_state_reg[30]  <= 8'h1e ;
		bmc2cpld_state_reg[31]  <= 8'h1f ;
		bmc2cpld_state_reg[32]  <= 8'h00 ;
		bmc2cpld_state_reg[33]  <= 8'h00 ;
		bmc2cpld_state_reg[34]  <= 8'h00 ;
		bmc2cpld_state_reg[35]  <= 8'h00 ;
		bmc2cpld_state_reg[36]  <= 8'h00 ;
		bmc2cpld_state_reg[37]  <= 8'h00 ;
		bmc2cpld_state_reg[38]  <= 8'h00 ;
		bmc2cpld_state_reg[39]  <= 8'h00 ;
		bmc2cpld_state_reg[40]  <= 8'h00 ;
		bmc2cpld_state_reg[41]  <= 8'h00 ;
		bmc2cpld_state_reg[42]  <= 8'h00 ;
		bmc2cpld_state_reg[43]  <= 8'h00 ;
		bmc2cpld_state_reg[44]  <= 8'h00 ;
		bmc2cpld_state_reg[45]  <= 8'h00 ;
		bmc2cpld_state_reg[46]  <= 8'h00 ;
		bmc2cpld_state_reg[47]  <= 8'h00 ;
		bmc2cpld_state_reg[48]  <= 8'h30 ;
		bmc2cpld_state_reg[49]  <= 8'h31 ;
		bmc2cpld_state_reg[50]  <= 8'h32 ;
		bmc2cpld_state_reg[51]  <= 8'h33 ;
		bmc2cpld_state_reg[52]  <= 8'h34 ;
		bmc2cpld_state_reg[53]  <= 8'h35 ;
		bmc2cpld_state_reg[54]  <= 8'h36 ;
		bmc2cpld_state_reg[55]  <= 8'h37 ;
		bmc2cpld_state_reg[56]  <= 8'h38 ;
		bmc2cpld_state_reg[57]  <= 8'h39 ;
		bmc2cpld_state_reg[58]  <= 8'h3a ;
		bmc2cpld_state_reg[59]  <= 8'h3b ;
		bmc2cpld_state_reg[60]  <= 8'h3c ;
		bmc2cpld_state_reg[61]  <= 8'h3d ;
		bmc2cpld_state_reg[62]  <= 8'h3e ;
		bmc2cpld_state_reg[63]  <= 8'h3f ;
		bmc2cpld_state_reg[64]  <= 8'h55 ;
		bmc2cpld_state_reg[65]  <= 8'h55 ;
		bmc2cpld_state_reg[66]  <= 8'h55 ;
		bmc2cpld_state_reg[67]  <= 8'h55 ;
		bmc2cpld_state_reg[68]  <= 8'h44 ;
		bmc2cpld_state_reg[69]  <= 8'h45 ;
		bmc2cpld_state_reg[70]  <= 8'h46 ;
		bmc2cpld_state_reg[71]  <= 8'h47 ;
		bmc2cpld_state_reg[72]  <= 8'h48 ;
		bmc2cpld_state_reg[73]  <= 8'h49 ;
		bmc2cpld_state_reg[74]  <= 8'h4a ;
		bmc2cpld_state_reg[75]  <= 8'h4b ;
		bmc2cpld_state_reg[76]  <= 8'h4c ;
		bmc2cpld_state_reg[77]  <= 8'h4d ;
		bmc2cpld_state_reg[78]  <= 8'h4e ;
		bmc2cpld_state_reg[79]  <= 8'h4f ;
		bmc2cpld_state_reg[80]  <= 8'h00 ;
		bmc2cpld_state_reg[81]  <= 8'h51 ;
		bmc2cpld_state_reg[82]  <= 8'h52 ;
		bmc2cpld_state_reg[83]  <= 8'h53 ;
		bmc2cpld_state_reg[84]  <= 8'h54 ;
		bmc2cpld_state_reg[85]  <= 8'h55 ;
		bmc2cpld_state_reg[86]  <= 8'h56 ;
		bmc2cpld_state_reg[87]  <= 8'h57 ;
		bmc2cpld_state_reg[88]  <= 8'h00 ;
		bmc2cpld_state_reg[89]  <= 8'h59 ;
		bmc2cpld_state_reg[90]  <= 8'h5a ;
		bmc2cpld_state_reg[91]  <= 8'h5b ;
		bmc2cpld_state_reg[92]  <= 8'h5c ;
		bmc2cpld_state_reg[93]  <= 8'h5d ;
		bmc2cpld_state_reg[94]  <= 8'h5e ;
		bmc2cpld_state_reg[95]  <= 8'h5f ;
		bmc2cpld_state_reg[96]  <= 8'h60 ;
		bmc2cpld_state_reg[97]  <= 8'h61 ;
		bmc2cpld_state_reg[98]  <= 8'h62 ;
		bmc2cpld_state_reg[99]  <= 8'h63 ;
		bmc2cpld_state_reg[100]  <= 8'h64 ;
		bmc2cpld_state_reg[101]  <= 8'h65 ;
		bmc2cpld_state_reg[102]  <= 8'h66 ;
		bmc2cpld_state_reg[103]  <= 8'h67 ;
		bmc2cpld_state_reg[104]  <= 8'h68 ;
		bmc2cpld_state_reg[105]  <= 8'h69 ;
		bmc2cpld_state_reg[106]  <= 8'h6a ;
		bmc2cpld_state_reg[107]  <= 8'h6b ;
		bmc2cpld_state_reg[108]  <= 8'h6c ;
		bmc2cpld_state_reg[109]  <= 8'h6d ;
		bmc2cpld_state_reg[110]  <= 8'h6e ;
		bmc2cpld_state_reg[111]  <= 8'h6f ;
		bmc2cpld_state_reg[112]  <= 8'h70 ;
		bmc2cpld_state_reg[113]  <= 8'h71 ;
		bmc2cpld_state_reg[114]  <= 8'h72 ;
		bmc2cpld_state_reg[115]  <= 8'h73 ;
		bmc2cpld_state_reg[116]  <= 8'h74 ;
		bmc2cpld_state_reg[117]  <= 8'h75 ;
		bmc2cpld_state_reg[118]  <= 8'h76 ;
		bmc2cpld_state_reg[119]  <= 8'h77 ;
		bmc2cpld_state_reg[120]  <= 8'h78 ;
		bmc2cpld_state_reg[121]  <= 8'h79 ;
		bmc2cpld_state_reg[122]  <= 8'h7a ;
		bmc2cpld_state_reg[123]  <= 8'h7b ;
		bmc2cpld_state_reg[124]  <= 8'h7c ;
		bmc2cpld_state_reg[125]  <= 8'h7d ;
		bmc2cpld_state_reg[126]  <= 8'h7e ;
		bmc2cpld_state_reg[127]  <= 8'h7f ;
		bmc2cpld_state_reg[128]  <= 8'h80 ;
		bmc2cpld_state_reg[129]  <= 8'h81 ;
		bmc2cpld_state_reg[130]  <= 8'h82 ;
		bmc2cpld_state_reg[131]  <= 8'h83 ;
		bmc2cpld_state_reg[132]  <= 8'h84 ;
		bmc2cpld_state_reg[133]  <= 8'h85 ;
		bmc2cpld_state_reg[134]  <= 8'h86 ;
		bmc2cpld_state_reg[135]  <= 8'h87 ;
		bmc2cpld_state_reg[136]  <= 8'h88 ;
		bmc2cpld_state_reg[137]  <= 8'h89 ;
		bmc2cpld_state_reg[138]  <= 8'h8a ;
		bmc2cpld_state_reg[139]  <= 8'h8b ;
		bmc2cpld_state_reg[140]  <= 8'h8c ;
		bmc2cpld_state_reg[141]  <= 8'h8d ;
		bmc2cpld_state_reg[142]  <= 8'h8e ;
		bmc2cpld_state_reg[143]  <= 8'h8f ;
		bmc2cpld_state_reg[144]  <= 8'h90 ;
		bmc2cpld_state_reg[145]  <= 8'h91 ;
		bmc2cpld_state_reg[146]  <= 8'h92 ;
		bmc2cpld_state_reg[147]  <= 8'h93 ;
		bmc2cpld_state_reg[148]  <= 8'h94 ;
		bmc2cpld_state_reg[149]  <= 8'h95 ;
		bmc2cpld_state_reg[150]  <= 8'h96 ;
		bmc2cpld_state_reg[151]  <= 8'h97 ;
		bmc2cpld_state_reg[152]  <= 8'h98 ;
		bmc2cpld_state_reg[153]  <= 8'h99 ;
		bmc2cpld_state_reg[154]  <= 8'h9a ;
		bmc2cpld_state_reg[155]  <= 8'h9b ;
		bmc2cpld_state_reg[156]  <= 8'h9c ;
		bmc2cpld_state_reg[157]  <= 8'h9d ;
		bmc2cpld_state_reg[158]  <= 8'h9e ;
		bmc2cpld_state_reg[159]  <= 8'h9f ;
		bmc2cpld_state_reg[160]  <= 8'h00 ;
		bmc2cpld_state_reg[161]  <= 8'ha1 ;
		bmc2cpld_state_reg[162]  <= 8'ha2 ;
		bmc2cpld_state_reg[163]  <= 8'ha3 ;
		bmc2cpld_state_reg[164]  <= 8'ha4 ;
		bmc2cpld_state_reg[165]  <= 8'ha5 ;
		bmc2cpld_state_reg[166]  <= 8'ha6 ;
		bmc2cpld_state_reg[167]  <= 8'ha7 ;
		bmc2cpld_state_reg[168]  <= 8'ha8 ;
		bmc2cpld_state_reg[169]  <= 8'ha9 ;
		bmc2cpld_state_reg[170]  <= 8'haa ;
		bmc2cpld_state_reg[171]  <= 8'hab ;
		bmc2cpld_state_reg[172]  <= 8'hac ;
		bmc2cpld_state_reg[173]  <= 8'had ;
		bmc2cpld_state_reg[174]  <= 8'hae ;
		bmc2cpld_state_reg[175]  <= 8'haf ;
		bmc2cpld_state_reg[176]  <= 8'hb0 ;
		bmc2cpld_state_reg[177]  <= 8'hb1 ;
		bmc2cpld_state_reg[178]  <= 8'hb2 ;
		bmc2cpld_state_reg[179]  <= 8'hb3 ;
		bmc2cpld_state_reg[180]  <= 8'hb4 ;
		bmc2cpld_state_reg[181]  <= 8'hb5 ;
		bmc2cpld_state_reg[182]  <= 8'hb6 ;
		bmc2cpld_state_reg[183]  <= 8'hb7 ;
		bmc2cpld_state_reg[184]  <= 8'hb8 ;
		bmc2cpld_state_reg[185]  <= 8'hb9 ;
		bmc2cpld_state_reg[186]  <= 8'hba ;
		bmc2cpld_state_reg[187]  <= 8'hbb ;
		bmc2cpld_state_reg[188]  <= 8'hbc ;
		bmc2cpld_state_reg[189]  <= 8'hbd ;
		bmc2cpld_state_reg[190]  <= 8'hbe ;
		bmc2cpld_state_reg[191]  <= 8'hbf ;
		bmc2cpld_state_reg[192]  <= 8'hc0 ;
		bmc2cpld_state_reg[193]  <= 8'hc1 ;
		bmc2cpld_state_reg[194]  <= 8'hc2 ;
		bmc2cpld_state_reg[195]  <= 8'hc3 ;
		bmc2cpld_state_reg[196]  <= 8'hc4 ;
		bmc2cpld_state_reg[197]  <= 8'hc5 ;
		bmc2cpld_state_reg[198]  <= 8'hc6 ;
		bmc2cpld_state_reg[199]  <= 8'hc7 ;
		bmc2cpld_state_reg[200]  <= 8'hc8 ;
		bmc2cpld_state_reg[201]  <= 8'hc9 ;
		bmc2cpld_state_reg[202]  <= 8'hca ;
		bmc2cpld_state_reg[203]  <= 8'hcb ;
		bmc2cpld_state_reg[204]  <= 8'hcc ;
		bmc2cpld_state_reg[205]  <= 8'hcd ;
		bmc2cpld_state_reg[206]  <= 8'hce ;
		bmc2cpld_state_reg[207]  <= 8'hcf ;
		bmc2cpld_state_reg[208]  <= 8'hd0 ;
		bmc2cpld_state_reg[209]  <= 8'hd1 ;
		bmc2cpld_state_reg[210]  <= 8'hd2 ;
		bmc2cpld_state_reg[211]  <= 8'hd3 ;
		bmc2cpld_state_reg[212]  <= 8'hd4 ;
		bmc2cpld_state_reg[213]  <= 8'hd5 ;
		bmc2cpld_state_reg[214]  <= 8'hd6 ;
		bmc2cpld_state_reg[215]  <= 8'hd7 ;
		bmc2cpld_state_reg[216]  <= 8'hd8 ;
		bmc2cpld_state_reg[217]  <= 8'hd9 ;
		bmc2cpld_state_reg[218]  <= 8'hda ;
		bmc2cpld_state_reg[219]  <= 8'hdb ;
		bmc2cpld_state_reg[220]  <= 8'hdc ;
		bmc2cpld_state_reg[221]  <= 8'hdd ;
		bmc2cpld_state_reg[222]  <= 8'hde ;
		bmc2cpld_state_reg[223]  <= 8'hdf ;
		bmc2cpld_state_reg[224]  <= 8'he0 ;
		bmc2cpld_state_reg[225]  <= 8'he1 ;
		bmc2cpld_state_reg[226]  <= 8'he2 ;
		bmc2cpld_state_reg[227]  <= 8'he3 ;
		bmc2cpld_state_reg[228]  <= 8'he4 ;
		bmc2cpld_state_reg[229]  <= 8'he5 ;
		bmc2cpld_state_reg[230]  <= 8'he6 ;
		bmc2cpld_state_reg[231]  <= 8'he7 ;
		bmc2cpld_state_reg[232]  <= 8'he8 ;
		bmc2cpld_state_reg[233]  <= 8'he9 ;
		bmc2cpld_state_reg[234]  <= 8'hea ;
		bmc2cpld_state_reg[235]  <= 8'heb ;
		bmc2cpld_state_reg[236]  <= 8'hec ;
		bmc2cpld_state_reg[237]  <= 8'hed ;
		bmc2cpld_state_reg[238]  <= 8'hee ;
		bmc2cpld_state_reg[239]  <= 8'hef ;
		bmc2cpld_state_reg[240]  <= 8'hf0 ;
		bmc2cpld_state_reg[241]  <= 8'hf1 ;
		bmc2cpld_state_reg[242]  <= 8'hf2 ;
		bmc2cpld_state_reg[243]  <= 8'hf3 ;
		bmc2cpld_state_reg[244]  <= 8'hf4 ;
		bmc2cpld_state_reg[245]  <= 8'hf5 ;
		//CPLD VERSION DATE
		bmc2cpld_state_reg[246]  <= 8'h20 ;
		bmc2cpld_state_reg[247]  <= 8'h25 ;
		bmc2cpld_state_reg[248]  <= 8'h12 ;
		bmc2cpld_state_reg[249]  <= 8'h18 ;
		//CPLD VERSION TIME
		bmc2cpld_state_reg[250]  <= 8'h20 ;
		bmc2cpld_state_reg[251]  <= 8'h41 ;
		bmc2cpld_state_reg[252]  <= 8'h00 ;
		bmc2cpld_state_reg[253]  <= 8'hzz ;
		//CPLD DEBUG VERSION
		bmc2cpld_state_reg[254]  <= 8'h00 ;
		//CPLD RELEASE VERSION
		bmc2cpld_state_reg[255]  <= 8'h02 ;
	end
	else begin
		bmc2cpld_state_reg[0]		<= w_sgpiom1_rxdata[7:0] ;
		bmc2cpld_state_reg[1]		<= w_sgpiom1_rxdata[15:8] ;
		bmc2cpld_state_reg[2]		<= w_sgpiom1_rxdata[23:16] ;
		bmc2cpld_state_reg[3]		<= w_sgpiom1_rxdata[31:24] ;
		bmc2cpld_state_reg[4]		<= w_sgpiom1_rxdata[39:32] ;
		bmc2cpld_state_reg[5]		<= w_sgpiom2_rxdata[7:0] ;
		bmc2cpld_state_reg[6]		<= w_sgpiom2_rxdata[15:8] ;
		bmc2cpld_state_reg[7]		<= w_sgpiom2_rxdata[23:16] ;
		bmc2cpld_state_reg[8]		<= w_sgpiom3_rxdata[7:0] ;
		bmc2cpld_state_reg[9]		<= w_sgpiom4_rxdata[7:0] ;
		bmc2cpld_state_reg[10]		<= w_sgpiom4_rxdata[15:8] ;
		bmc2cpld_state_reg[11]		<= w_sgpiom4_rxdata[23:16] ;
		bmc2cpld_state_reg[12]		<= w_sgpiom4_rxdata[31:24] ;
		bmc2cpld_state_reg[13]		<= w_sgpios0_rxdata[95:88] ;
		bmc2cpld_state_reg[14]		<= w_sgpios0_rxdata[7:0] ;

		case(iic_wr_state)
		IDLE: begin
			//if((bmc_iic_rw == 1'b0) && (bmc_iic_addr == 'd1) && (wr_flag_bit == 1'b0)) begin
			if((bmc_iic_rw == 1'b0) && (wr_flag_bit == 1'b0)) begin
				iic_wr_state <= BMC_IIC_WR;
				wr_flag_bit  <= 1'b1;
			end
			//else if((ls7a_iic_rw == 1'b0) && (ls7a_iic_addr == 'd1) && (wr_flag_bit == 1'b0)) begin
				//iic_wr_state <= LS7A_IIC_WR;
				//wr_flag_bit  <= 1'b1;
			//end
			else begin
				iic_wr_state <= IDLE;
			end
		end
		BMC_IIC_WR: begin
			if(bmc_iic_rw == 1'b1) begin
				iic_wr_state <= IDLE;
				wr_flag_bit  <= 1'b0;
				case(bmc_iic_addr)
					8'h00:	bmc2cpld_state_reg[0] <= bmc_iic_wdata;
					8'h01:	bmc2cpld_state_reg[1] <= bmc_iic_wdata;
					8'h02:	begin
								bmc2cpld_state_reg[2][0] <= bmc_iic_wdata[0];
							end
					8'h03:	begin 	
								bmc2cpld_state_reg[3][7:4] <= bmc_iic_wdata[7:4]; 
								bmc2cpld_state_reg[3][1:0] <= bmc_iic_wdata[1:0];
							end
					8'h04:	bmc2cpld_state_reg[4] <= bmc_iic_wdata;
					8'h05:	bmc2cpld_state_reg[5] <= bmc_iic_wdata;
					8'h06:	bmc2cpld_state_reg[6] <= bmc_iic_wdata;
					8'h07:	bmc2cpld_state_reg[7] <= bmc_iic_wdata;
					8'h08:	bmc2cpld_state_reg[8] <= bmc_iic_wdata;
					8'h09:	bmc2cpld_state_reg[9] <= bmc_iic_wdata;
					8'h0a:	bmc2cpld_state_reg[10] <= bmc_iic_wdata;
					8'h0b:	bmc2cpld_state_reg[11] <= bmc_iic_wdata;
					8'h0c:	bmc2cpld_state_reg[12] <= bmc_iic_wdata;
					8'h0d:	bmc2cpld_state_reg[13] <= bmc_iic_wdata;
					8'h0e:	bmc2cpld_state_reg[14] <= bmc_iic_wdata;
					8'h0f:	bmc2cpld_state_reg[15] <= bmc_iic_wdata;
					8'h10:	bmc2cpld_state_reg[16][7:1] <= bmc_iic_wdata[7:1];
					8'h11:	bmc2cpld_state_reg[17] <= bmc_iic_wdata;
					8'h12:	bmc2cpld_state_reg[18] <= bmc_iic_wdata;
					8'h13:	bmc2cpld_state_reg[19] <= bmc_iic_wdata;
					8'h14:	bmc2cpld_state_reg[20]  <= bmc_iic_wdata ;
					8'h15:	bmc2cpld_state_reg[21]  <= bmc_iic_wdata ;
					8'h16:	bmc2cpld_state_reg[22]  <= bmc_iic_wdata ;
					8'h17:	bmc2cpld_state_reg[23]  <= bmc_iic_wdata ;
					8'h18:	bmc2cpld_state_reg[24]  <= bmc_iic_wdata ;
					8'h19:	bmc2cpld_state_reg[25]  <= bmc_iic_wdata ;
					8'h1a:	bmc2cpld_state_reg[26]  <= bmc_iic_wdata ;
					8'h1b:	bmc2cpld_state_reg[27]  <= bmc_iic_wdata ;
					8'h1c:	bmc2cpld_state_reg[28]  <= bmc_iic_wdata ;
					8'h1d:	bmc2cpld_state_reg[29]  <= bmc_iic_wdata ;
					8'h1e:	bmc2cpld_state_reg[30]  <= bmc_iic_wdata ;
					8'h1f:	bmc2cpld_state_reg[31]  <= bmc_iic_wdata ;
					//8'h20:	bmc2cpld_state_reg[32]  <= bmc_iic_wdata ;
					//8'h21:	bmc2cpld_state_reg[33]  <= bmc_iic_wdata ;
					//8'h22:	bmc2cpld_state_reg[34]  <= bmc_iic_wdata ;
					//8'h23:	bmc2cpld_state_reg[35]  <= bmc_iic_wdata ;
					//8'h24:	bmc2cpld_state_reg[36]  <= bmc_iic_wdata ;
					//8'h25:	bmc2cpld_state_reg[37]  <= bmc_iic_wdata ;
					//8'h26:	bmc2cpld_state_reg[38]  <= bmc_iic_wdata ;
					//8'h27:	bmc2cpld_state_reg[39]  <= bmc_iic_wdata ;
					//8'h28:	bmc2cpld_state_reg[40]  <= bmc_iic_wdata ;
					//8'h29:	bmc2cpld_state_reg[41]  <= bmc_iic_wdata ;
					//8'h2a:	bmc2cpld_state_reg[42]  <= bmc_iic_wdata ;
					//8'h2b:	bmc2cpld_state_reg[43]  <= bmc_iic_wdata ;
					//8'h2c:	bmc2cpld_state_reg[44]  <= bmc_iic_wdata ;
					//8'h2d:	bmc2cpld_state_reg[45]  <= bmc_iic_wdata ;
					//8'h2e:	bmc2cpld_state_reg[46]  <= bmc_iic_wdata ;
					//8'h2f:	bmc2cpld_state_reg[47]  <= bmc_iic_wdata ;
					//8'h30:	bmc2cpld_state_reg[48]  <= bmc_iic_wdata ;
					//8'h31:	bmc2cpld_state_reg[49]  <= bmc_iic_wdata ;
					//8'h32:	bmc2cpld_state_reg[50]  <= bmc_iic_wdata ;
					//8'h33:	bmc2cpld_state_reg[51]  <= bmc_iic_wdata ;
					//8'h34:	bmc2cpld_state_reg[52]  <= bmc_iic_wdata ;
					//8'h35:	bmc2cpld_state_reg[53]  <= bmc_iic_wdata ;
					//8'h36:	bmc2cpld_state_reg[54]  <= bmc_iic_wdata ;
					//8'h37:	bmc2cpld_state_reg[55]  <= bmc_iic_wdata ;
					//8'h38:	bmc2cpld_state_reg[56]  <= bmc_iic_wdata ;
					//8'h39:	bmc2cpld_state_reg[57]  <= bmc_iic_wdata ;
					//8'h3a:	bmc2cpld_state_reg[58]  <= bmc_iic_wdata ;
					//8'h3b:	bmc2cpld_state_reg[59]  <= bmc_iic_wdata ;
					//8'h3c:	bmc2cpld_state_reg[60]  <= bmc_iic_wdata ;
					//8'h3d:	bmc2cpld_state_reg[61]  <= bmc_iic_wdata ;
					//8'h3e:	bmc2cpld_state_reg[62]  <= bmc_iic_wdata ;
					//8'h3f:	bmc2cpld_state_reg[63]  <= bmc_iic_wdata ;
					8'h40:	bmc2cpld_state_reg[64]  <= bmc_iic_wdata ;
					8'h41:	bmc2cpld_state_reg[65]  <= bmc_iic_wdata ;
					8'h42:	bmc2cpld_state_reg[66]  <= bmc_iic_wdata ;
					8'h43:	bmc2cpld_state_reg[67]  <= bmc_iic_wdata ;
					8'h44:	bmc2cpld_state_reg[68]  <= bmc_iic_wdata ;
					8'h45:	bmc2cpld_state_reg[69]  <= bmc_iic_wdata ;
					8'h46:	bmc2cpld_state_reg[70]  <= bmc_iic_wdata ;
					8'h47:	bmc2cpld_state_reg[71]  <= bmc_iic_wdata ;
					8'h48:	bmc2cpld_state_reg[72]  <= bmc_iic_wdata ;
					8'h49:	bmc2cpld_state_reg[73]  <= bmc_iic_wdata ;
					8'h4a:	bmc2cpld_state_reg[74]  <= bmc_iic_wdata ;
					8'h4b:	bmc2cpld_state_reg[75]  <= bmc_iic_wdata ;
					8'h4c:	bmc2cpld_state_reg[76]  <= bmc_iic_wdata ;
					8'h4d:	bmc2cpld_state_reg[77]  <= bmc_iic_wdata ;
					8'h4e:	bmc2cpld_state_reg[78]  <= bmc_iic_wdata ;
					8'h4f:	bmc2cpld_state_reg[79]  <= bmc_iic_wdata ;
					//8'h50:	bmc2cpld_state_reg[80]  <= bmc_iic_wdata ;
					8'h51:	bmc2cpld_state_reg[81]  <= bmc_iic_wdata ;
					8'h52:	bmc2cpld_state_reg[82]  <= bmc_iic_wdata ;
					8'h53:	bmc2cpld_state_reg[83]  <= bmc_iic_wdata ;
					8'h54:	bmc2cpld_state_reg[84]  <= bmc_iic_wdata ;
					8'h55:	bmc2cpld_state_reg[85]  <= bmc_iic_wdata ;
					8'h56:	bmc2cpld_state_reg[86]  <= bmc_iic_wdata ;
					8'h57:	bmc2cpld_state_reg[87]  <= bmc_iic_wdata ;
					//8'h58:	bmc2cpld_state_reg[88]  <= bmc_iic_wdata ;
					8'h59:	bmc2cpld_state_reg[89]  <= bmc_iic_wdata ;
					8'h5a:	bmc2cpld_state_reg[90]  <= bmc_iic_wdata ;
					8'h5b:	bmc2cpld_state_reg[91]  <= bmc_iic_wdata ;
					8'h5c:	bmc2cpld_state_reg[92]  <= bmc_iic_wdata ;
					8'h5d:	bmc2cpld_state_reg[93]  <= bmc_iic_wdata ;
					8'h5e:	bmc2cpld_state_reg[94]  <= bmc_iic_wdata ;
					8'h5f:	bmc2cpld_state_reg[95]  <= bmc_iic_wdata ;
					8'h60:	bmc2cpld_state_reg[96]  <= bmc_iic_wdata ;
					8'h61:	bmc2cpld_state_reg[97]  <= bmc_iic_wdata ;
					8'h62:	bmc2cpld_state_reg[98]  <= bmc_iic_wdata ;
					8'h63:	bmc2cpld_state_reg[99]  <= bmc_iic_wdata ;
					8'h64:	bmc2cpld_state_reg[100]  <= bmc_iic_wdata ;
					8'h65:	bmc2cpld_state_reg[101]  <= bmc_iic_wdata ;
					8'h66:	bmc2cpld_state_reg[102]  <= bmc_iic_wdata ;
					8'h67:	bmc2cpld_state_reg[103]  <= bmc_iic_wdata ;
					8'h68:	bmc2cpld_state_reg[104]  <= bmc_iic_wdata ;
					8'h69:	bmc2cpld_state_reg[105]  <= bmc_iic_wdata ;
					8'h6a:	bmc2cpld_state_reg[106]  <= bmc_iic_wdata ;
					8'h6b:	bmc2cpld_state_reg[107]  <= bmc_iic_wdata ;
					8'h6c:	bmc2cpld_state_reg[108]  <= bmc_iic_wdata ;
					8'h6d:	bmc2cpld_state_reg[109]  <= bmc_iic_wdata ;
					8'h6e:	bmc2cpld_state_reg[110]  <= bmc_iic_wdata ;
					8'h6f:	bmc2cpld_state_reg[111]  <= bmc_iic_wdata ;
					8'h70:	bmc2cpld_state_reg[112]  <= bmc_iic_wdata ;
					8'h71:	bmc2cpld_state_reg[113]  <= bmc_iic_wdata ;
					8'h72:	bmc2cpld_state_reg[114]  <= bmc_iic_wdata ;
					8'h73:	bmc2cpld_state_reg[115]  <= bmc_iic_wdata ;
					8'h74:	bmc2cpld_state_reg[116]  <= bmc_iic_wdata ;
					8'h75:	bmc2cpld_state_reg[117]  <= bmc_iic_wdata ;
					8'h76:	bmc2cpld_state_reg[118]  <= bmc_iic_wdata ;
					8'h77:	bmc2cpld_state_reg[119]  <= bmc_iic_wdata ;
					8'h78:	bmc2cpld_state_reg[120]  <= bmc_iic_wdata ;
					8'h79:	bmc2cpld_state_reg[121]  <= bmc_iic_wdata ;
					8'h7a:	bmc2cpld_state_reg[122]  <= bmc_iic_wdata ;
					8'h7b:	bmc2cpld_state_reg[123]  <= bmc_iic_wdata ;
					8'h7c:	bmc2cpld_state_reg[124]  <= bmc_iic_wdata ;
					8'h7d:	bmc2cpld_state_reg[125]  <= bmc_iic_wdata ;
					8'h7e:	bmc2cpld_state_reg[126]  <= bmc_iic_wdata ;
					8'h7f:	bmc2cpld_state_reg[127]  <= bmc_iic_wdata ;
					8'h80:	bmc2cpld_state_reg[128]  <= bmc_iic_wdata ;
					8'h81:	bmc2cpld_state_reg[129]  <= bmc_iic_wdata ;
					8'h82:	bmc2cpld_state_reg[130]  <= bmc_iic_wdata ;
					8'h83:	bmc2cpld_state_reg[131]  <= bmc_iic_wdata ;
					8'h84:	bmc2cpld_state_reg[132]  <= bmc_iic_wdata ;
					8'h85:	bmc2cpld_state_reg[133]  <= bmc_iic_wdata ;
					8'h86:	bmc2cpld_state_reg[134]  <= bmc_iic_wdata ;
					8'h87:	bmc2cpld_state_reg[135]  <= bmc_iic_wdata ;
					8'h88:	bmc2cpld_state_reg[136]  <= bmc_iic_wdata ;
					8'h89:	bmc2cpld_state_reg[137]  <= bmc_iic_wdata ;
					8'h8a:	bmc2cpld_state_reg[138]  <= bmc_iic_wdata ;
					8'h8b:	bmc2cpld_state_reg[139]  <= bmc_iic_wdata ;
					8'h8c:	bmc2cpld_state_reg[140]  <= bmc_iic_wdata ;
					8'h8d:	bmc2cpld_state_reg[141]  <= bmc_iic_wdata ;
					8'h8e:	bmc2cpld_state_reg[142]  <= bmc_iic_wdata ;
					8'h8f:	bmc2cpld_state_reg[143]  <= bmc_iic_wdata ;
					8'h90:	bmc2cpld_state_reg[144]  <= bmc_iic_wdata ;
					8'h91:	bmc2cpld_state_reg[145]  <= bmc_iic_wdata ;
					8'h92:	bmc2cpld_state_reg[146]  <= bmc_iic_wdata ;
					8'h93:	bmc2cpld_state_reg[147]  <= bmc_iic_wdata ;
					8'h94:	bmc2cpld_state_reg[148]  <= bmc_iic_wdata ;
					8'h95:	bmc2cpld_state_reg[149]  <= bmc_iic_wdata ;
					8'h96:	bmc2cpld_state_reg[150]  <= bmc_iic_wdata ;
					8'h97:	bmc2cpld_state_reg[151]  <= bmc_iic_wdata ;
					8'h98:	bmc2cpld_state_reg[152]  <= bmc_iic_wdata ;
					8'h99:	bmc2cpld_state_reg[153]  <= bmc_iic_wdata ;
					8'h9a:	bmc2cpld_state_reg[154]  <= bmc_iic_wdata ;
					8'h9b:	bmc2cpld_state_reg[155]  <= bmc_iic_wdata ;
					8'h9c:	bmc2cpld_state_reg[156]  <= bmc_iic_wdata ;
					8'h9d:	bmc2cpld_state_reg[157]  <= bmc_iic_wdata ;
					8'h9e:	bmc2cpld_state_reg[158]  <= bmc_iic_wdata ;
					8'h9f:	bmc2cpld_state_reg[159]  <= bmc_iic_wdata ;
					//8'ha0:	bmc2cpld_state_reg[160][6:0]  <= bmc_iic_wdata[6:0] ;
					8'ha1:	bmc2cpld_state_reg[161]  <= bmc_iic_wdata ;
					8'ha2:	bmc2cpld_state_reg[162]  <= bmc_iic_wdata ;
					8'ha3:	bmc2cpld_state_reg[163]  <= bmc_iic_wdata ;
					8'ha4:	bmc2cpld_state_reg[164]  <= bmc_iic_wdata ;
					8'ha5:	bmc2cpld_state_reg[165]  <= bmc_iic_wdata ;
					8'ha6:	bmc2cpld_state_reg[166]  <= bmc_iic_wdata ;
					8'ha7:	bmc2cpld_state_reg[167]  <= bmc_iic_wdata ;
					8'ha8:	bmc2cpld_state_reg[168]  <= bmc_iic_wdata ;
					8'ha9:	bmc2cpld_state_reg[169]  <= bmc_iic_wdata ;
					8'haa:	bmc2cpld_state_reg[170]  <= bmc_iic_wdata ;
					8'hab:	bmc2cpld_state_reg[171]  <= bmc_iic_wdata ;
					8'hac:	bmc2cpld_state_reg[172]  <= bmc_iic_wdata ;
					8'had:	bmc2cpld_state_reg[173]  <= bmc_iic_wdata ;
					8'hae:	bmc2cpld_state_reg[174]  <= bmc_iic_wdata ;
					8'haf:	bmc2cpld_state_reg[175]  <= bmc_iic_wdata ;
					8'hb0:	bmc2cpld_state_reg[176]  <= bmc_iic_wdata ;
					8'hb1:	bmc2cpld_state_reg[177]  <= bmc_iic_wdata ;
					8'hb2:	bmc2cpld_state_reg[178]  <= bmc_iic_wdata ;
					8'hb3:	bmc2cpld_state_reg[179]  <= bmc_iic_wdata ;
					8'hb4:	bmc2cpld_state_reg[180]  <= bmc_iic_wdata ;
					8'hb5:	bmc2cpld_state_reg[181]  <= bmc_iic_wdata ;
					8'hb6:	bmc2cpld_state_reg[182]  <= bmc_iic_wdata ;
					8'hb7:	bmc2cpld_state_reg[183]  <= bmc_iic_wdata ;
					8'hb8:	bmc2cpld_state_reg[184]  <= bmc_iic_wdata ;
					8'hb9:	bmc2cpld_state_reg[185]  <= bmc_iic_wdata ;
					8'hba:	bmc2cpld_state_reg[186]  <= bmc_iic_wdata ;
					8'hbb:	bmc2cpld_state_reg[187]  <= bmc_iic_wdata ;
					8'hbc:	bmc2cpld_state_reg[188]  <= bmc_iic_wdata ;
					8'hbd:	bmc2cpld_state_reg[189]  <= bmc_iic_wdata ;
					8'hbe:	bmc2cpld_state_reg[190]  <= bmc_iic_wdata ;
					8'hbf:	bmc2cpld_state_reg[191]  <= bmc_iic_wdata ;
					8'hc0:	bmc2cpld_state_reg[192]  <= bmc_iic_wdata ;
					8'hc1:	bmc2cpld_state_reg[193]  <= bmc_iic_wdata ;
					8'hc2:	bmc2cpld_state_reg[194]  <= bmc_iic_wdata ;
					8'hc3:	bmc2cpld_state_reg[195]  <= bmc_iic_wdata ;
					8'hc4:	bmc2cpld_state_reg[196]  <= bmc_iic_wdata ;
					8'hc5:	bmc2cpld_state_reg[197]  <= bmc_iic_wdata ;
					8'hc6:	bmc2cpld_state_reg[198]  <= bmc_iic_wdata ;
					8'hc7:	bmc2cpld_state_reg[199]  <= bmc_iic_wdata ;
					8'hc8:	bmc2cpld_state_reg[200]  <= bmc_iic_wdata ;
					8'hc9:	bmc2cpld_state_reg[201]  <= bmc_iic_wdata ;
					8'hca:	bmc2cpld_state_reg[202]  <= bmc_iic_wdata ;
					8'hcb:	bmc2cpld_state_reg[203]  <= bmc_iic_wdata ;
					8'hcc:	bmc2cpld_state_reg[204]  <= bmc_iic_wdata ;
					8'hcd:	bmc2cpld_state_reg[205]  <= bmc_iic_wdata ;
					8'hce:	bmc2cpld_state_reg[206]  <= bmc_iic_wdata ;
					8'hcf:	bmc2cpld_state_reg[207]  <= bmc_iic_wdata ;
					8'hd0:	bmc2cpld_state_reg[208]  <= bmc_iic_wdata ;
					8'hd1:	bmc2cpld_state_reg[209]  <= bmc_iic_wdata ;
					8'hd2:	bmc2cpld_state_reg[210]  <= bmc_iic_wdata ;
					8'hd3:	bmc2cpld_state_reg[211]  <= bmc_iic_wdata ;
					8'hd4:	bmc2cpld_state_reg[212]  <= bmc_iic_wdata ;
					8'hd5:	bmc2cpld_state_reg[213]  <= bmc_iic_wdata ;
					8'hd6:	bmc2cpld_state_reg[214]  <= bmc_iic_wdata ;
					8'hd7:	bmc2cpld_state_reg[215]  <= bmc_iic_wdata ;
					8'hd8:	bmc2cpld_state_reg[216]  <= bmc_iic_wdata ;
					8'hd9:	bmc2cpld_state_reg[217]  <= bmc_iic_wdata ;
					8'hda:	bmc2cpld_state_reg[218]  <= bmc_iic_wdata ;
					8'hdb:	bmc2cpld_state_reg[219]  <= bmc_iic_wdata ;
					8'hdc:	bmc2cpld_state_reg[220]  <= bmc_iic_wdata ;
					8'hdd:	bmc2cpld_state_reg[221]  <= bmc_iic_wdata ;
					8'hde:	bmc2cpld_state_reg[222]  <= bmc_iic_wdata ;
					8'hdf:	bmc2cpld_state_reg[223]  <= bmc_iic_wdata ;
					8'he0:	bmc2cpld_state_reg[224]  <= bmc_iic_wdata ;
					8'he1:	bmc2cpld_state_reg[225]  <= bmc_iic_wdata ;
					8'he2:	bmc2cpld_state_reg[226]  <= bmc_iic_wdata ;
					8'he3:	bmc2cpld_state_reg[227]  <= bmc_iic_wdata ;
					8'he4:	bmc2cpld_state_reg[228]  <= bmc_iic_wdata ;
					8'he5:	bmc2cpld_state_reg[229]  <= bmc_iic_wdata ;
					8'he6:	bmc2cpld_state_reg[230]  <= bmc_iic_wdata ;
					8'he7:	bmc2cpld_state_reg[231]  <= bmc_iic_wdata ;
					8'he8:	bmc2cpld_state_reg[232]  <= bmc_iic_wdata ;
					8'he9:	bmc2cpld_state_reg[233]  <= bmc_iic_wdata ;
					8'hea:	bmc2cpld_state_reg[234]  <= bmc_iic_wdata ;
					8'heb:	bmc2cpld_state_reg[235]  <= bmc_iic_wdata ;
					8'hec:	bmc2cpld_state_reg[236]  <= bmc_iic_wdata ;
					8'hed:	bmc2cpld_state_reg[237]  <= bmc_iic_wdata ;
					8'hee:	bmc2cpld_state_reg[238]  <= bmc_iic_wdata ;
					8'hef:	bmc2cpld_state_reg[239]  <= bmc_iic_wdata ;
					8'hf0:	bmc2cpld_state_reg[240]  <= bmc_iic_wdata ;
					8'hf1:	bmc2cpld_state_reg[241]  <= bmc_iic_wdata ;
					8'hf2:	bmc2cpld_state_reg[242]  <= bmc_iic_wdata ;
					8'hf3:	bmc2cpld_state_reg[243]  <= bmc_iic_wdata ;
					8'hf4:	bmc2cpld_state_reg[244]  <= bmc_iic_wdata ;
					8'hf5:	bmc2cpld_state_reg[245]  <= bmc_iic_wdata ;
					//8'hf6:	bmc2cpld_state_reg[246]  <= bmc_iic_wdata ;
					//8'hf7:	bmc2cpld_state_reg[247]  <= bmc_iic_wdata ;
					//8'hf8:	bmc2cpld_state_reg[248]  <= bmc_iic_wdata ;
					//8'hf9:	bmc2cpld_state_reg[249]  <= bmc_iic_wdata ;
					//8'hfa:	bmc2cpld_state_reg[250]  <= bmc_iic_wdata ;
					//8'hfb:	bmc2cpld_state_reg[251]  <= bmc_iic_wdata ;
					//8'hfc:	bmc2cpld_state_reg[252]  <= bmc_iic_wdata ;
					//8'hfd:	bmc2cpld_state_reg[253]  <= bmc_iic_wdata ;
					//8'hfe:	bmc2cpld_state_reg[254]  <= bmc_iic_wdata ;
					//8'hff:	bmc2cpld_state_reg[255]  <= bmc_iic_wdata ;
					default: ;
				endcase
			end
			else begin
				iic_wr_state <= BMC_IIC_WR;
			end
		end
		//LS7A_IIC_WR: begin
			//if(ls7a_iic_rw == 1'b1) begin
				//iic_wr_state <= IDLE;
				//wr_flag_bit  <= 1'b0;
				//case(ls7a_iic_addr)
					//8'h00:	bmc2cpld_state_reg[0] <= bmc_iic_wdata;
					//8'h01:	bmc2cpld_state_reg[1] <= bmc_iic_wdata;
					//8'h02:	bmc2cpld_state_reg[2] <= bmc_iic_wdata;
					//8'h03:	bmc2cpld_state_reg[3] <= bmc_iic_wdata;
					//8'h04:	bmc2cpld_state_reg[4] <= bmc_iic_wdata;
					//8'h05:	bmc2cpld_state_reg[5] <= bmc_iic_wdata;
					//8'h06:	bmc2cpld_state_reg[6] <= bmc_iic_wdata;
					//8'h07:	bmc2cpld_state_reg[7] <= bmc_iic_wdata;
					//8'h08:	bmc2cpld_state_reg[8] <= bmc_iic_wdata;
					//8'h09:	bmc2cpld_state_reg[9] <= bmc_iic_wdata;
					//8'h0a:	bmc2cpld_state_reg[10] <= bmc_iic_wdata;
					//8'h0b:	bmc2cpld_state_reg[11] <= bmc_iic_wdata;
					//8'h0c:	bmc2cpld_state_reg[12] <= bmc_iic_wdata;
					//8'h0d:	bmc2cpld_state_reg[13] <= bmc_iic_wdata;
					//8'h0e:	bmc2cpld_state_reg[14] <= bmc_iic_wdata;
					//8'h0f:	bmc2cpld_state_reg[15] <= bmc_iic_wdata;
					//8'h10:	bmc2cpld_state_reg[16] <= bmc_iic_wdata;
					//8'h11:	bmc2cpld_state_reg[17] <= bmc_iic_wdata;
					//8'h12:	bmc2cpld_state_reg[18] <= bmc_iic_wdata;
					//8'h13:	bmc2cpld_state_reg[19] <= bmc_iic_wdata;
				//endcase
			//end
			//else begin
				//iic_wr_state <= LS7A_IIC_WR;
			//end
		//end
		//CLEAR_WR_FLAG_BIT: begin							//reserved
			//iic_wr_state <= IDLE;
		//end
		default: iic_wr_state <= IDLE;
		endcase
	end
end


//wire ls7a_sdaIn,ls7a_scl,ls7a_sdaOut;

//i2cSlave iic_slave_ls7a(
  //.rst_n       (w_sys_rst_n), 
  //.clk         (w_sys_clk), 
////  .scl         (LS7A_I2C1_SCL), 
////  .sda         (LS7A_I2C1_SDA), 
  //.scl(ls7a_scl),
  //.sdaIn(ls7a_sdaIn),  
  //.sdaOut(ls7a_sdaOut),
  //.RAM_DO      (ls7a_iic_rdata), 
  //.RAM_DI      (ls7a_iic_wdata), 
  //.RAM_Addr    (ls7a_iic_addr), 
  //.RAM_RW      (ls7a_iic_rw),   //1: write, 0: read
  //.I2C_ADDRESS (7'b1001101)
////   .I2C_ADDRESS (7'b1000011)             //for simulation
//);

//assign ls7a_sdaIn = LS7A_I2C1_CPLD_SDA;
//assign ls7a_scl = LS7A_I2C1_CPLD_SCL     ;
//assign LS7A_I2C1_CPLD_SDA = (ls7a_sdaOut == 1'b0) ? 1'b0 : 1'bz;


wire	bmc_scl,bmc_sdaIn,bmc_sdaOut;
i2cSlave iic_slave_bmc(
  .rst_n       (w_sys_rst_n), 
  .clk         (w_sys_clk), 
  .scl(bmc_scl),
  .sdaIn(bmc_sdaIn),  
  .sdaOut(bmc_sdaOut), 
  .RAM_DO      (bmc_iic_rdata), 
  .RAM_DI      (bmc_iic_wdata), 
  .RAM_Addr    (bmc_iic_addr), 
  .RAM_RW      (bmc_iic_rw),  //1: write, 0: read
  .I2C_ADDRESS (7'b1000011)
);   

assign bmc_sdaIn = CPLD_REG_I2C_SDA ;
assign bmc_scl = CPLD_REG_I2C_SCL ;

assign CPLD_REG_I2C_SDA = (bmc_sdaOut == 0 ) ? 1'b0 : 1'bz;

efb efb_inst (
	.wb_clk_i(w_sys_clk),
	.i2c1_scl(BMC_I2C3_PAL_S_SCL),
	.i2c1_sda(BMC_I2C3_PAL_S_SDA)
);


endmodule


