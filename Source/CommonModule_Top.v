//======================================================================================================
// WinSetCreationPos=3,3,1300,1093
//======================================================================================================

// Version Number:
// The version number is set in the lookup table definition for the signal X_Default_Parameter_Values_d[7:0] in the Parameter Module.  Do a search
// for "Verilog Version Number LS" and "Verilog Version Number MS", and you'll find it.  Remember to bump the version every time fixes are downloaded
// to the entire population of manufactured CH8s.

//	1.9		9_20_17		Fixed bug where ReUse_Old_Header and Header_On_Hand got swapped at output of X0->X1 pipeline register in MIDI_Message_Rx

module CommonModule_Top 
(
	A_Button_ShiftDat,
    XTAL_256x96k_512x48k_Pin,

	LED_Power_A,
	X_SerDat_Out_E,														// To SpdNet LEDs
	X_ParDat_Stb_E,														// To SpdNet LEDs
	X_SerClk_Out_E,														// To SpdNet LEDs
	X_Test_SerDat_Out_A,
	X_Test_ParDat_Stb_A,
	X_Test_SerClk_Out_A,
	X_Button_Sh_H_Ld_L,
	X_Button_Shift_Clk,
	Test_Point_1,
	Test_Point_2,
	Test_Point_3,
	Test_Point_4
);    

    parameter       HW_Simulator_in_Use		= 1'b 0;                 	// Default is 0, but this will
                                                                        // be set to 1 by the simulator.
    input           A_Button_ShiftDat;
    input           XTAL_256x96k_512x48k_Pin;

    output          LED_Power_A;
    output          X_SerDat_Out_E;										// To SpdNet LEDs
    output          X_ParDat_Stb_E;										// To SpdNet LEDs
    output          X_SerClk_Out_E;										// To SpdNet LEDs
	output			X_Test_SerDat_Out_A;
	output			X_Test_ParDat_Stb_A;
	output			X_Test_SerClk_Out_A;
	output			X_Button_Sh_H_Ld_L;
	output			X_Button_Shift_Clk;
    output          Test_Point_1;										// Test
    output          Test_Point_2;										// Test
    output          Test_Point_3;										// Test
    output          Test_Point_4;										// Test

	// Template:
    //------------------------------------------------------------------------------------
/*
	CommonModule_Top	#(1'b 1) 
	CommonModule_Top 
	(
		.A_Button_ShiftDat					(),	
		.XTAL_256x96k_512x48k_Pin			(),	

	    .LED_Power_A						(),										
	    .X_SerDat_Out_E						(),										// To SpdNet LEDs
	    .X_ParDat_Stb_E						(),										// To SpdNet LEDs
	    .X_SerClk_Out_E						(),										// To SpdNet LEDs
	    .X_Test_SerDat_Out_A				(),										
	    .X_Test_ParDat_Stb_A				(),										
	    .X_Test_SerClk_Out_A				(),
	    .X_Button_Sh_H_Ld_L					(),										
	    .X_Button_Shift_Clk					(),										
	    .Test_Point_1						(),										// Test
	    .Test_Point_2						(),										// Test
	    .Test_Point_3						(),										// Test
	    .Test_Point_4						()										// Test
	);    
*/
    //==================================================================================================
	// Include Files:

//	`include        "c:/Saves/MultiApp_Projects/Amelias_Compass/Slices/CommonModule/Verilog/CommonModule_Verilog_Rev_1_0/Source/CommonModule_Includes.v"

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

	// CommonModule_Free_Running_Clock_Module: 		
	wire			X_512x96k_1024x48k_Clk;
	wire			X_Time_Base_96k_pulse;
	wire			X_Time_Base_48k_pulse;
	wire			X_Time_Base_24k_pulse;
	wire			X_One_Millisec_pulse;
	wire			X_One_Millisec_Toggle;
	wire			X_Hundredth_Second_pulse;
	wire			X_Tenth_Second_pulse;
	wire			X_Half_Second_pulse;
	wire			X_Half_Second_Toggle;
	wire			X_Two_Second_pulse;
	wire			X_PowerUp_Init_pulse_d;
	wire	[10:0]	X_Clock_Tick_Number;

	wire			X_PowerUp_Delay;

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
	wire			X_Button_0_Pressed_pulse;
	wire			X_Button_1_Pressed_pulse;
	wire			X_Button_2_Pressed_pulse;
	wire			X_Button_3_Pressed_pulse;

	// CommonModule_Test_Module: 		
	wire	[6:0]	X_Digit_0_7seg;
	wire	[6:0]	X_Digit_1_7seg;
	wire	[6:0]	X_Digit_2_7seg;
	wire	[6:0]	X_Digit_3_7seg;

    //------------------------------------------------------------------------------------
    // Declarations for combinatorial assignments:

	wire			LED_Power_A;

	wire			Test_Point_1;
	wire			Test_Point_2;
	wire			Test_Point_3;
	wire			Test_Point_4;

    //==================================================================================================
    // Wire Assignments:
    // (none)

	assign			LED_Power_A				= X_LED_Power_Grn_d;

	assign			Test_Point_1			= X_Half_Second_Toggle;
	assign			Test_Point_2			= X_SerDat_Out_E;
	assign			Test_Point_3			= X_ParDat_Stb_E;
	assign			Test_Point_4			= X_SerClk_Out_E;

    //==================================================================================================
    // Component Instantiations:

	CommonModule_Free_Running_Clock_Module 
	CommonModule_Free_Running_Clock_Module 
	(
		.XTAL_256x96k_512x48k_Pin			(XTAL_256x96k_512x48k_Pin),	

	    .X_512x96k_1024x48k_Clk				(X_512x96k_1024x48k_Clk),
	    .X_Time_Base_768k_pulse				(X_Time_Base_768k_pulse),
	    .X_Time_Base_384k_pulse				(),
	    .X_Time_Base_192k_pulse				(X_Time_Base_192k_pulse),
	    .X_Time_Base_96k_pulse				(X_Time_Base_96k_pulse),
	    .X_Time_Base_48k_pulse				(X_Time_Base_48k_pulse),
	    .X_Time_Base_24k_pulse				(X_Time_Base_24k_pulse),
	    .X_One_Millisec_pulse				(X_One_Millisec_pulse),
	    .X_One_Millisec_Toggle				(X_One_Millisec_Toggle),
	    .X_Hundredth_Second_pulse			(X_Hundredth_Second_pulse),
	    .X_Tenth_Second_pulse				(X_Tenth_Second_pulse),
	    .X_Half_Second_pulse				(X_Half_Second_pulse),
	    .X_Half_Second_Toggle				(X_Half_Second_Toggle),
	    .X_Two_Second_pulse					(X_Two_Second_pulse),
	    .X_PowerUp_Init_pulse_d				(X_PowerUp_Init_pulse_d),
	    .X_Clock_Tick_Number				(X_Clock_Tick_Number[10:0])				// Test
	);    

    //------------------------------------------------------------------------------------

	SRFF
	X_PowerUp_Delay_FF
	(
		.Swin_H_Rwin_L						(1'b 0),	// rwin
		.S									(X_PowerUp_Init_pulse_d),
		.R									(X_One_Millisec_pulse),
		.clk								(X_512x96k_1024x48k_Clk),
	    
		.Q									(X_PowerUp_Delay)
	);

    //------------------------------------------------------------------------------------

	CommonModule_LED_Module 
	CommonModule_LED_Module 
	(
		.HW_Simulator_in_Use				(HW_Simulator_in_Use),
	    .X_Time_Base_192k_pulse				(X_Time_Base_192k_pulse),
	    .X_One_Millisec_pulse				(X_One_Millisec_pulse),
	    .X_Half_Second_pulse				(X_Half_Second_pulse),
	    .X_Half_Second_Toggle				(X_Half_Second_Toggle),
		.X_Digit_0_7seg						(X_Digit_0_7seg[6:0]),	
		.X_Digit_1_7seg						(X_Digit_1_7seg[6:0]),	
		.X_Digit_2_7seg						(X_Digit_2_7seg[6:0]),	
		.X_Digit_3_7seg						(X_Digit_3_7seg[6:0]),	
		.X_512x96k_1024x48k_Clk				(X_512x96k_1024x48k_Clk),	

	    .X_LED_Power_Grn_d					(X_LED_Power_Grn_d),
	    .X_SerDat_Out_E						(X_SerDat_Out_E),						// To SpdNet LEDs
	    .X_ParDat_Stb_E						(X_ParDat_Stb_E),						// To SpdNet LEDs
	    .X_SerClk_Out_E						(X_SerClk_Out_E),						// To SpdNet LEDs
	    .X_Test_SerDat_Out_A				(X_Test_SerDat_Out_A),										
	    .X_Test_ParDat_Stb_A				(X_Test_ParDat_Stb_A),										
	    .X_Test_SerClk_Out_A				(X_Test_SerClk_Out_A)										
	);    

    //------------------------------------------------------------------------------------

	CommonModule_Button_Module
	CommonModule_Button_Module
	(
		.HW_Simulator_in_Use				(HW_Simulator_in_Use),
	    .A_Button_ShiftDat					(A_Button_ShiftDat),
	    .X_One_Millisec_pulse				(X_One_Millisec_pulse),
	    .X_Time_Base_48k_pulse				(X_Time_Base_48k_pulse),
		.X_512x96k_1024x48k_Clk				(X_512x96k_1024x48k_Clk),	

		.X_Button_Sh_H_Ld_L					(X_Button_Sh_H_Ld_L),	
		.X_Button_Shift_Clk					(X_Button_Shift_Clk),	
		.X_Button_0_Pressed_pulse			(X_Button_0_Pressed_pulse),	
		.X_Button_1_Pressed_pulse			(X_Button_1_Pressed_pulse),	
		.X_Button_2_Pressed_pulse			(X_Button_2_Pressed_pulse),	
		.X_Button_3_Pressed_pulse			(X_Button_3_Pressed_pulse)	
	);

    //------------------------------------------------------------------------------------

	CommonModule_Test_Module
	CommonModule_Test_Module
	(
		.X_Button_0_Pressed_pulse			(X_Button_0_Pressed_pulse),	
		.X_Button_1_Pressed_pulse			(X_Button_1_Pressed_pulse),	
		.X_Button_2_Pressed_pulse			(X_Button_2_Pressed_pulse),	
		.X_Button_3_Pressed_pulse			(X_Button_3_Pressed_pulse),	
		.X_512x96k_1024x48k_Clk				(X_512x96k_1024x48k_Clk),	

		.X_Digit_0_7seg						(X_Digit_0_7seg[6:0]),	
		.X_Digit_1_7seg						(X_Digit_1_7seg[6:0]),	
		.X_Digit_2_7seg						(X_Digit_2_7seg[6:0]),	
		.X_Digit_3_7seg						(X_Digit_3_7seg[6:0])	
	);

   //==================================================================================================
    // Combinatorial Blocks:
    // (none)

    //==================================================================================================
    // Synchronous Blocks:
    // (none)
        
    //==================================================================================================

endmodule
