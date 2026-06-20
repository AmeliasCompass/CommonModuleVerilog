//======================================================================================================
// WinSetCreationPos=3,3,1300,820
//======================================================================================================
// This module uses 512x as the primary clock, with the assumption that surrounding circuitry will use that primary clock as well.  
// Signals with a "pulse" suffix thus have pulses lasting one tick of the 512x clock.
// The Clock_Tick_Number counter output is 11 bits wide, enough for four sample periods. 

// This version is meant for a 3.3V board with external LVDS transceivers.
//======================================================================================================

// This module is the starting point for any SpdNet-compatible product.

//======================================================================================================
`timescale  1 ns  /  1 ps

module CommonModule_16Daisy_Top 
(
	A_Test_Button_ShiftDat,
	A_UP_BPM_Rx,
    A_DN_BPM_Rx,
	A_MPU0_SPI1_MOSI,
	A_MPU0_SPI1_CLK,
	A_UP_PLL512x,
	XTAL_256x_Pin,

	RR_UP_Imp512xClk,
	SH_UP_BPM_Tx,
	SH_DN_BPM_Tx,
	X_LED_Power_Grn_d,
	X_SerDat_Out_E,														// To SpdNet LEDs
	X_ParDat_Stb_E,														// To SpdNet LEDs
	X_SerClk_Out_E,														// To SpdNet LEDs
	X_Test_SerDat_Out_A,
	X_Test_ParDat_Stb_A,
	X_Test_SerClk_Out_A,
	X_Button_Sh_H_Ld_L,
	X_Button_Shift_Clk,
	X_MPU0_SPI2_MOSI,
	X_MPU0_SPI2_CLK,
	Test_Point_1,
	Test_Point_2,
	Test_Point_3,
	Test_Point_4,
	Close_Test_Point_B5,
	Close_Test_Point_A3
);    

    parameter       HW_Simulator_in_Use		= 1'b 0;                 	// Default is 0, but this will be set to 1 by the simulator.

	input           A_Test_Button_ShiftDat;
	input           A_UP_BPM_Rx;
	input           A_DN_BPM_Rx;
	input           A_MPU0_SPI1_MOSI;
	input           A_MPU0_SPI1_CLK;

	input			A_UP_PLL512x;
    input           XTAL_256x_Pin;

	output			RR_UP_Imp512xClk;
	output          SH_UP_BPM_Tx;
	output			SH_DN_BPM_Tx;
    output          X_LED_Power_Grn_d;									
    output          X_SerDat_Out_E;										// To SpdNet LEDs
    output          X_ParDat_Stb_E;										// To SpdNet LEDs
    output          X_SerClk_Out_E;										// To SpdNet LEDs
	output			X_Test_SerDat_Out_A;
	output			X_Test_ParDat_Stb_A;
	output			X_Test_SerClk_Out_A;
	output			X_Button_Sh_H_Ld_L;
	output			X_Button_Shift_Clk;
	output			X_MPU0_SPI2_MOSI;
	output			X_MPU0_SPI2_CLK;
    output          Test_Point_1;
    output          Test_Point_2;
    output          Test_Point_3;
    output          Test_Point_4;
	output			Close_Test_Point_B5;
	output			Close_Test_Point_A3;

	// Template:
    //------------------------------------------------------------------------------------
/*
	CommonModule_16Daisy_Top	#(1'b 1) 
	CommonModule_16Daisy_Top 
	(
		.A_Test_Button_ShiftDat				(),
		.A_UP_BPM_Rx						(),	
		.A_DN_BPM_Rx						(),	
		.A_MPU0_SPI1_MOSI					(),
		.A_MPU0_SPI1_CLK					(),
		.A_UP_PLL512x						(),	
		.XTAL_256x_Pin						(),	

		.RR_UP_Imp512xClk					(),
		.SH_UP_BPM_Tx						(),
		.SH_DN_BPM_Tx						(),
		.X_LED_Power_Grn_d					(),
	    .X_SerDat_Out_E						(),										// To SpdNet LEDs
	    .X_ParDat_Stb_E						(),										// To SpdNet LEDs
	    .X_SerClk_Out_E						(),										// To SpdNet LEDs
	    .X_Test_SerDat_Out_A				(),										
	    .X_Test_ParDat_Stb_A				(),										
	    .X_Test_SerClk_Out_A				(),
	    .X_Button_Sh_H_Ld_L					(),										
	    .X_Button_Shift_Clk					(),										
		.X_MPU0_SPI2_MOSI					(),
		.X_MPU0_SPI2_CLK					(),
	    .Test_Point_1						(),										// Test
	    .Test_Point_2						(),										// Test
	    .Test_Point_3						(),										// Test
	    .Test_Point_4						(),										// Test
	    .Close_Test_Point_B5				(),										// Test
	    .Close_Test_Point_A3				()										// Test
	);    
*/
    //==================================================================================================
	// Include Files:

	`include        "C:\Saves\MultiApp_Projects\Amelias_Compass\SpdNet\Verilog\SpdNet16Daisy\Source\SpdNet16Daisy_Includes.v"

    //==================================================================================================
	// Defines:
    // (none)

    //==================================================================================================
    // Register Declarations:
    
    // Flip-flops, i.e., outputs of synchronous blocks:
    // (none)

    // Outputs of combinatorial blocks:
    // (none)
            
    //==================================================================================================
    // Wire Declarations:
    
    // Outputs of instantiated modules:

	//	SpdNet16Daisy_Clock_Module:
	wire			X_4096xClk; 		
	wire			X_1024xClk; 		
	wire			X_512xClk;
	wire			X_Time_Base_96k_pulse;
	wire			X_Time_Base_48k_pulse;
	wire			X_Time_Base_24k_pulse;
	wire			X_Time_Base_12k_pulse;
	wire			X_Time_Base_6k_pulse;
	wire			X_Half_Millisec_pulse;
	wire			X_One_Millisec_pulse;
	wire			X_Half_Second_Toggle;
	wire			X_Two_Second_pulse;
	wire			X_PowerUp_Init_pulse_d;
	wire	[1:0]	X_DummyBits;
	wire	[7:0]	X_ByteLaneInt;
	wire	[2:0]	X_ByteLaneFrac;

	wire			X_ButtonTest_LinkProcess_En;

	// SpdNet16Daisy_Top:
	wire			RR_UP_Imp512xClk;									// To off-chip PL902 PLL chip
	wire			SH_UP_BPM_Tx;
	wire			SH_DN_BPM_Tx;
	wire	[7:0]	X_EOC_DevNum;
	wire	[3:0]	X_DN_ImpMode;
	wire	[7:0]	S_Compensated_ByteLaneInt;
	wire	[2:0]	S_Compensated_ByteLaneFrac;
	wire	[3:0]	X_HOC_Mode;
	wire	[3:0]	X_UP_ImpMode;
	wire	[7:0]	X_UP_DaisyChain_Position;
	wire			X_I_am_HOC;
	wire			X_I_am_EOC;

	// CommonModule_LED_Module:
	wire			X_LED_Power_Grn_d; 		
	wire			X_SerDat_Out_E;
	wire			X_ParDat_Stb_E;
	wire			X_SerClk_Out_E;
	wire			X_Test_SerDat_Out_A;
	wire			X_Test_ParDat_Stb_A;
	wire			X_Test_SerClk_Out_A;

	// CommonModule_Button_Module: 		
	wire			X_Button_Sh_H_Ld_L;
	wire			X_Button_Shift_Clk;
	wire			X_Button_0_Debounce;
	wire			X_Button_1_Debounce;
	wire			X_Button_2_Debounce;
	wire			X_Button_3_Debounce;
	wire			X_Button_0_Pressed_pulse;
	wire			X_Button_1_Pressed_pulse;
	wire			X_Button_2_Pressed_pulse;
	wire			X_Button_3_Pressed_pulse;

	// CommonModule_Test_Module: 		
	wire	[7:0]	X_Digit_0_7seg;
	wire	[7:0]	X_Digit_1_7seg;
	wire	[7:0]	X_Digit_2_7seg;
	wire	[7:0]	X_Digit_3_7seg;

	// CommonModule_16Daisy_Control_SubSystem: 		
	wire			X_MPU0_SPI2_MOSI;
	wire			X_MPU0_SPI2_CLK;

    //------------------------------------------------------------------------------------

    // Declarations for combinatorial assignments:

	wire	[3:0]	X_UP_Mode_d;

	wire 			X_SpdNet_DN_LinkStatus_LED_Yel;
	wire 			X_SpdNet_DN_LinkStatus_LED_Grn;
	wire 			X_SpdNet_UP_LinkStatus_LED_Yel;
	wire 			X_SpdNet_UP_LinkStatus_LED_Grn;

	wire			Force_LinkProcess_Test;
	wire			X_Test_LinkProcess_En_d;
	wire			X_Test_LinkProcess_pulses_d;

	wire			Test_Point_1;
	wire			Test_Point_2;
	wire			Test_Point_3;
	wire			Test_Point_4;
	wire			Close_Test_Point_B5;
	wire			Close_Test_Point_A3;

    //==================================================================================================
    // Wire Assignments:

 	assign 			X_UP_Mode_d[3:0]
 										=	(
 												X_I_am_HOC
 												?
 												X_HOC_Mode[3:0]
												:
 												X_UP_ImpMode[3:0]
											);

 	assign 			X_SpdNet_DN_LinkStatus_LED_Yel
 										=	(
 												(X_DN_ImpMode[3:0] != 4'h 0)
												&
 												(X_DN_ImpMode[3:0] != `IMPMODE_6_RUN_MODE)
											);

 	assign 			X_SpdNet_DN_LinkStatus_LED_Grn 
 										=	(X_DN_ImpMode[3:0] == `IMPMODE_6_RUN_MODE);

 	assign 			X_SpdNet_UP_LinkStatus_LED_Yel
 										=	(
 												(X_UP_ImpMode[3:0] != 4'h 0)
												&
 												(X_UP_ImpMode[3:0] != `IMPMODE_6_RUN_MODE)
 											);

 	assign 			X_SpdNet_UP_LinkStatus_LED_Grn 
 										=	(X_UP_ImpMode[3:0] == `IMPMODE_6_RUN_MODE);

 	assign 			Force_LinkProcess_Test 			
 										=	1'b 0;							// 0 means "Normal", 1 means enable the test for simulation.
																			// !!! Don't forget to turn it off !!!
 	assign 			X_Test_LinkProcess_En_d 			
 										=	(
 												Force_LinkProcess_Test
 												?
												1'b 1
 												:
												X_ButtonTest_LinkProcess_En
 											);

 	assign 			X_Test_LinkProcess_pulses_d 			
 										=	(
 												Force_LinkProcess_Test
 												?
//												X_Time_Base_6k_pulse
												X_Half_Millisec_pulse
 												:
												X_Button_0_Pressed_pulse
 											);

	assign			Close_Test_Point_B5		=	1'b 0;

	assign			Close_Test_Point_A3		=	X_Test_ParDat_Stb_A;	// This fixes one particular board whose pin D12 blew up.  This test point
																		// can be reassigned; it will just disable the test board display on the
																		// particular board.

	assign	Test_Point_1	=	A_MPU0_SPI1_MOSI;	
	assign	Test_Point_2	=	A_MPU0_SPI1_CLK;

//	assign	Test_Point_1	=	SpdNet16Daisy_Top.SpdNet16Daisy_Core.SpdNet16Daisy_UP_Import.SpdNet16Daisy_UP_Import_Reframer.n_Enable_Byte_Reframing_d;
//	assign	Test_Point_2	=	SpdNet16Daisy_Top.SpdNet16Daisy_Core.SpdNet16Daisy_UP_Import.SpdNet16Daisy_UP_Import_Reframer.n_One_Bit_Toggling;
	assign	Test_Point_3	=	SpdNet16Daisy_Top.SpdNet16Daisy_Core.SpdNet16Daisy_UP_Import.SpdNet16Daisy_UP_Import_Reframer.n_CorrectionFactor_Updated_pulse;
	assign	Test_Point_4	=	SpdNet16Daisy_Top.SpdNet16Daisy_Core.SpdNet16Daisy_UP_Import.SpdNet16Daisy_UP_Import_Reframer.n_Prev_Bits_Toggling[0];

    //==================================================================================================
    // Component Instantiations:

	SpdNet16Daisy_Clock_Module 
	SpdNet16Daisy_Clock_Module 
	(
		.XTAL_256x_Pin						(XTAL_256x_Pin),	

	    .X_4096xClk							(X_4096xClk),
	    .X_2048xClk							(),
	    .X_1024xClk							(X_1024xClk),
	    .X_512xClk							(X_512xClk),							// 49.152 MHz
	    .X_Time_Base_12p288M_pulse			(),										// 128x
	    .X_Time_Base_768k_pulse				(),
	    .X_Time_Base_384k_pulse				(),
	    .X_Time_Base_192k_pulse				(),
	    .X_Time_Base_96k_pulse				(X_Time_Base_96k_pulse),
	    .X_Time_Base_48k_pulse				(X_Time_Base_48k_pulse),
	    .X_Time_Base_24k_pulse				(X_Time_Base_24k_pulse),				// 42 usec
	    .X_Time_Base_12k_pulse				(X_Time_Base_12k_pulse),				// 84 usec
	    .X_Time_Base_6k_pulse				(X_Time_Base_6k_pulse),					// 167 usec
	    .X_Half_Millisec_pulse				(X_Half_Millisec_pulse),				// 500 usec
	    .X_One_Millisec_pulse				(X_One_Millisec_pulse),
	    .X_One_Millisec_Toggle				(),
	    .X_Hundredth_Second_pulse			(),
	    .X_Tenth_Second_pulse				(),
	    .X_Tenth_Second_Toggle				(),
	    .X_Half_Second_pulse				(),
	    .X_Half_Second_Toggle				(X_Half_Second_Toggle),
	    .X_Two_Second_pulse					(X_Two_Second_pulse),
	    .X_PowerUp_Init_pulse_d				(X_PowerUp_Init_pulse_d),
	    .X_Clock_Tick_Number				({X_DummyBits[1:0], X_ByteLaneInt[7:0], X_ByteLaneFrac[2:0]}),										
		.A_PLL_Locked						()										
	);    

    //------------------------------------------------------------------------------------

	Toggle_Variable_Width	#(1)
	X_ButtonTest_LinkProcess_En_FF
	(
		.sres								(1'b 0),
		.ld_en								(1'b 0),
		.D									(1'b 0),
		.tog_en								(X_Button_3_Pressed_pulse),
		.clk								(X_512xClk),
	    
		.Q									(X_ButtonTest_LinkProcess_En)
	);

    //------------------------------------------------------------------------------------

	SpdNet16Daisy_Top
	SpdNet16Daisy_Top 
	(
		.A_UP_BPM_Rx						(A_UP_BPM_Rx),	
		.A_DN_BPM_Rx						(A_DN_BPM_Rx),	
		.A_UP_PLL512x						(A_UP_PLL512x),	
		.X_PowerUp_Init_pulse_d				(X_PowerUp_Init_pulse_d),	
		.X_ByteLaneInt						(X_ByteLaneInt[7:0]),
		.X_ByteLaneFrac						(X_ByteLaneFrac[2:0]),
		.X_Test_Disconnect_Button			(X_Button_2_Debounce),	
	    .X_Test_LinkProcess_En				(X_Test_LinkProcess_En_d),
		.X_Test_LinkProcess_pulses			(X_Test_LinkProcess_pulses_d),
		.X_512xClk							(X_512xClk),	
		.X_1024xClk							(X_1024xClk),	
		.X_4096xClk							(X_4096xClk),	

		.RR_UP_Imp512xClk					(RR_UP_Imp512xClk),
		.SH_UP_BPM_Tx						(SH_UP_BPM_Tx),
		.SH_DN_BPM_Tx						(SH_DN_BPM_Tx),
		.X_EOC_DevNum						(X_EOC_DevNum[7:0]),
		.X_DN_ImpMode						(X_DN_ImpMode[3:0]),
		.S_Compensated_ByteLaneInt			(S_Compensated_ByteLaneInt[7:0]),
		.S_Compensated_ByteLaneFrac			(S_Compensated_ByteLaneFrac[2:0]),
	    .X_HOC_Mode							(X_HOC_Mode[3:0]),
		.X_UP_ImpMode						(X_UP_ImpMode[3:0]),
		.X_UP_DaisyChain_Position			(X_UP_DaisyChain_Position[7:0]),
		.X_I_am_HOC							(X_I_am_HOC),
		.X_I_am_EOC							(X_I_am_EOC)
	);    

    //------------------------------------------------------------------------------------
	// This module may be overridden in Personality Module

	CommonModule_16Daisy_LED_Module 
	CommonModule_16Daisy_LED_Module 
	(
		.HW_Simulator_in_Use				(HW_Simulator_in_Use),
	    .X_Time_Base_96k_pulse				(X_Time_Base_96k_pulse),
	    .X_One_Millisec_pulse				(X_One_Millisec_pulse),
		.X_Digit_0_7seg						(X_Digit_0_7seg[7:0]),	
		.X_Digit_1_7seg						(X_Digit_1_7seg[7:0]),	
		.X_Digit_2_7seg						(X_Digit_2_7seg[7:0]),	
		.X_Digit_3_7seg						(X_Digit_3_7seg[7:0]),
	    .X_SpdNet_DN_Msg_Rx					(X_Half_Second_Toggle),
	    .X_SpdNet_DN_Msg_Tx					(!X_Half_Second_Toggle),
	    .X_SpdNet_UP_Msg_Rx					(X_Half_Second_Toggle),
	    .X_SpdNet_UP_Msg_Tx					(!X_Half_Second_Toggle),
		.X_SpdNet_DN_LinkStatus_LED_Yel		(X_SpdNet_DN_LinkStatus_LED_Yel),	
		.X_SpdNet_DN_LinkStatus_LED_Grn		(X_SpdNet_DN_LinkStatus_LED_Grn),	
		.X_SpdNet_UP_LinkStatus_LED_Yel		(X_SpdNet_UP_LinkStatus_LED_Yel),	
		.X_SpdNet_UP_LinkStatus_LED_Grn		(X_SpdNet_UP_LinkStatus_LED_Grn),
		.X_512xClk							(X_512xClk),	

	    .X_LED_Power_Grn_d					(X_LED_Power_Grn_d),
	    .X_SerDat_Out_E						(X_SerDat_Out_E),						// To SpdNet LEDs
	    .X_ParDat_Stb_E						(X_ParDat_Stb_E),						// To SpdNet LEDs
	    .X_SerClk_Out_E						(X_SerClk_Out_E),						// To SpdNet LEDs
	    .X_Test_SerDat_Out_A				(X_Test_SerDat_Out_A),										
	    .X_Test_ParDat_Stb_A				(X_Test_ParDat_Stb_A),										
	    .X_Test_SerClk_Out_A				(X_Test_SerClk_Out_A)										
	);    

    //------------------------------------------------------------------------------------
	// This module may be overridden in Personality Module

	CommonModule_16Daisy_Button_Module
	CommonModule_16Daisy_Button_Module
	(
		.HW_Simulator_in_Use				(HW_Simulator_in_Use),
	    .A_Test_Button_ShiftDat				(A_Test_Button_ShiftDat),
	    .X_One_Millisec_pulse				(X_One_Millisec_pulse),
	    .X_Time_Base_48k_pulse				(X_Time_Base_48k_pulse),
		.X_512xClk							(X_512xClk),	

		.X_Button_Sh_H_Ld_L					(X_Button_Sh_H_Ld_L),	
		.X_Button_Shift_Clk					(X_Button_Shift_Clk),	
		.X_Button_0_Debounce				(X_Button_0_Debounce),	
		.X_Button_1_Debounce				(X_Button_1_Debounce),	
		.X_Button_2_Debounce				(X_Button_2_Debounce),	
		.X_Button_3_Debounce				(X_Button_3_Debounce),	
		.X_Button_0_Pressed_pulse			(X_Button_0_Pressed_pulse),	
		.X_Button_1_Pressed_pulse			(X_Button_1_Pressed_pulse),	
		.X_Button_2_Pressed_pulse			(X_Button_2_Pressed_pulse),	
		.X_Button_3_Pressed_pulse			(X_Button_3_Pressed_pulse)	
	);

    //------------------------------------------------------------------------------------
	// This module may be overridden in Personality Module

	CommonModule_16Daisy_Test_Module
	CommonModule_16Daisy_Test_Module
	(
		.X_Button_0_Debounce				(X_Button_0_Debounce),	
		.X_Button_1_Debounce				(X_Button_1_Debounce),	
		.X_Button_2_Debounce				(X_Button_2_Debounce),	
		.X_Button_3_Debounce				(X_Button_3_Debounce),	
		.X_Button_0_Pressed_pulse			(X_Button_0_Pressed_pulse),	
		.X_Button_1_Pressed_pulse			(X_Button_1_Pressed_pulse),	
		.X_Button_2_Pressed_pulse			(X_Button_2_Pressed_pulse),	
		.X_Button_3_Pressed_pulse			(X_Button_3_Pressed_pulse),
		.X_Test_LinkProcess_En				(X_Test_LinkProcess_En_d),	
		.X_UP_DaisyChain_Position			(X_UP_DaisyChain_Position[7:0]),
		.X_UP_Mode							(X_UP_Mode_d[3:0]),	
		.X_DN_Mode							(X_DN_ImpMode[3:0]),	
		.X_I_am_HOC							(X_I_am_HOC),
		.X_I_am_EOC							(X_I_am_EOC),
		.X_512xClk							(X_512xClk),	

		.X_Digit_0_7seg						(X_Digit_0_7seg[7:0]),	
		.X_Digit_1_7seg						(X_Digit_1_7seg[7:0]),	
		.X_Digit_2_7seg						(X_Digit_2_7seg[7:0]),	
		.X_Digit_3_7seg						(X_Digit_3_7seg[7:0])	
	);

    //------------------------------------------------------------------------------------

	CommonModule_16Daisy_Control_SubSystem 
	CommonModule_16Daisy_Control_SubSystem 
	( 
		.A_MPU0_SPI1_MOSI					(A_MPU0_SPI1_MOSI),
		.A_MPU0_SPI1_CLK					(A_MPU0_SPI1_CLK),
		.X_512xClk							(X_512xClk),	

		.X_MPU0_SPI2_MOSI					(X_MPU0_SPI2_MOSI),         
		.X_MPU0_SPI2_CLK					(X_MPU0_SPI2_CLK)        
	);

    //==================================================================================================
    // Combinatorial Blocks:
    // (none)

    //==================================================================================================
    // Synchronous Blocks:
    // (none)
        
    //==================================================================================================

endmodule
