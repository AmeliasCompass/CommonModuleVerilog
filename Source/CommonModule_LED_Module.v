module CommonModule_LED_Module 
(
	HW_Simulator_in_Use,
	X_Time_Base_192k_pulse,
	X_One_Millisec_pulse,
	X_Half_Second_pulse,
	X_Half_Second_Toggle,
	X_Digit_0_7seg,
	X_Digit_1_7seg,
	X_Digit_2_7seg,
	X_Digit_3_7seg,
	X_512x96k_1024x48k_Clk,

	X_LED_Power_Grn_d,
	X_SerDat_Out_E,
	X_ParDat_Stb_E,
	X_SerClk_Out_E,
	X_Test_SerDat_Out_A,
	X_Test_ParDat_Stb_A,
	X_Test_SerClk_Out_A
);    

	input			HW_Simulator_in_Use;
	input			X_Time_Base_192k_pulse;
	input			X_One_Millisec_pulse;
	input			X_Half_Second_pulse;
	input			X_Half_Second_Toggle;
    input	[6:0]	X_Digit_0_7seg;
    input	[6:0]	X_Digit_1_7seg;
    input	[6:0]	X_Digit_2_7seg;
    input	[6:0]	X_Digit_3_7seg;
	input           X_512x96k_1024x48k_Clk;

	output			X_LED_Power_Grn_d;
	output			X_SerDat_Out_E;
	output			X_ParDat_Stb_E;
	output			X_SerClk_Out_E;
	output			X_Test_SerDat_Out_A;
	output			X_Test_ParDat_Stb_A;
	output			X_Test_SerClk_Out_A;

	// Template:
    //------------------------------------------------------------------------------------
/*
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
	    .X_SerDat_Out_E						(X_SerDat_Out_E),
	    .X_ParDat_Stb_E						(X_ParDat_Stb_E),
	    .X_SerClk_Out_E						(X_SerClk_Out_E),
	    .X_Test_SerDat_Out_A				(X_Test_SerDat_Out_A),										
	    .X_Test_ParDat_Stb_A				(X_Test_ParDat_Stb_A),										
	    .X_Test_SerClk_Out_A				(X_Test_SerClk_Out_A)										
	);    
*/
    //==================================================================================================
	// Include Files:
    // (none)

    //==================================================================================================
	// Defines:

	`define			HW_Brigthness_Code_BRIGHTEST		5'h 1F			 
	`define			HW_Brigthness_Code_ALMOST_BRIGHTEST	5'h 1D			 
	`define			HW_Brigthness_Code_DIM				5'h 19			 

    //==================================================================================================
    // Register Declarations:
    
    // Flip-flops, i.e., outputs of synchronous blocks:
    // (none)

    // Outputs of combinatorial blocks:
    // (none)

    //===================================================================================================
    // Wire Declarations:
    
    // Outputs of instantiated modules:

	wire            X_LED_Power_Grn_Normal;								// From LED Module

    wire    [17:0]  X_Blink_Count;
    wire    [8:0]   X_Brightness_Count;

	wire			X_SerDat_Out_E;
	wire			X_SerClk_Out_E;
	wire			X_ParDat_Stb_E;

	wire			X_Test_SerDat_Out_A;
	wire			X_Test_SerClk_Out_A;
	wire			X_Test_ParDat_Stb_A;

    // Declarations for Combinatorial Assignments:

	wire			X_LED_Power_Grn_d;

//	wire	[4:0]	HW_Brigthness_Code_BRIGHTEST;
//	wire	[4:0]	HW_Brigthness_Code_ALMOST_BRIGHTEST;
//	wire	[4:0]	HW_Brigthness_Code_DIM;
    
    //===================================================================================================
    // Wire Assignments:

	assign			X_LED_Power_Grn_d		=	(
//													X_Sequence_LEDs_State_del
//													?
//													X_Sequence_LEDs_Count[1:0] == 2'h 1
//													:
													X_LED_Power_Grn_Normal					// From LED Module
												);

    //------------------------------------------------------------------------------------
/*
	assign			HW_Brigthness_Code_BRIGHTEST[4:0]	
											=	(5'h 1F);

	assign			HW_Brigthness_Code_ALMOST_BRIGHTEST[4:0]	
											=	(5'h 1D);

	assign			HW_Brigthness_Code_DIM[4:0]	
											=	(5'h 19);
*/
    //==================================================================================================
    // Component Instantiations:

	SingleColor_LED_Module
	X_LED_Power_Grn_Normal_Module
	(
		.sres								(1'b 0),
		.X_Blink_Count						(
												HW_Simulator_in_Use
												?
												X_Blink_Count[5:0]
												:
												X_Blink_Count[17:12]
											),

		.X_Brightness_Count					(X_Brightness_Count[8:0]),
		.X_Blink_Rate						(3'h 1),
		.X_Brightness_Level_A				(`HW_Brigthness_Code_BRIGHTEST),
		.X_Brightness_Level_B				(`HW_Brigthness_Code_ALMOST_BRIGHTEST),
		.X_Clock							(X_512x96k_1024x48k_Clk),
	    
		.X_LED_Out							(X_LED_Power_Grn_Normal)
	);

	//------------------------------------------------------------------------------------

	Counter_Variable_Width	#(27)
	Blink_and_Brightness_Counter
	(
		.sres								(1'b 0),
		.ld_en								(1'b 0),
		.D									(27'h 000_0000),
        .cnt_en                             (1'b 1),
		.Up_H_Down_L						(1'b 1),		
		.clk								(X_512x96k_1024x48k_Clk),
	    
        .Q                                  (
                                                {
                                                    X_Blink_Count[17:0],
                                                    X_Brightness_Count[8:0]
                                                }
                                            )
	);

    //------------------------------------------------------------------------------------

	ShiftReg_to_595s						#(8) 
	ShiftReg_to_SpdNet_LEDs 
	(
	    .Capture_and_ShiftOut_Cmd_pulse		(
	    										HW_Simulator_in_Use
	    										?
												X_Time_Base_192k_pulse
	    										:
	    										X_Half_Second_pulse
	    									),

		.ParDat_In							(
												{
													X_Half_Second_Toggle
													?
													8'h 55
													:
													8'h AA
												}
											),

		.Clk								(X_512x96k_1024x48k_Clk),	

	    .SerDat_595_Out						(X_SerDat_Out_E),
	    .ParDat_Stb_595_Out					(X_ParDat_Stb_E),
	    .SerClk_595_Out						(X_SerClk_Out_E)
	);    

    //------------------------------------------------------------------------------------

	ShiftReg_to_595s						#(32) 
	ShiftReg_to_Test_PCB 
	(
	    .Capture_and_ShiftOut_Cmd_pulse		(
	    										HW_Simulator_in_Use
	    										?
												X_Time_Base_192k_pulse
	    										:
	    										X_One_Millisec_pulse
	    									),

		.ParDat_In							(
												{
													X_Digit_3_7seg[6:2],	
													1'b 0,
													X_Digit_3_7seg[1:0],
														
													X_Digit_2_7seg[6:2],	
													1'b 0,
													X_Digit_2_7seg[1:0],
														
													X_Digit_1_7seg[6:2],	
													1'b 0,
													X_Digit_1_7seg[1:0],
														
													X_Digit_0_7seg[6:2],	
													1'b 0,
													X_Digit_0_7seg[1:0]
												}
											),

		.Clk								(X_512x96k_1024x48k_Clk),	

	    .SerDat_595_Out						(X_Test_SerDat_Out_A),
	    .ParDat_Stb_595_Out					(X_Test_ParDat_Stb_A),
	    .SerClk_595_Out						(X_Test_SerClk_Out_A)
	);    

    //==================================================================================================
    // Combinatorial Blocks:
    // (none)

    //==================================================================================================
    // Synchronous Blocks:
    // (none)

    //==================================================================================================

endmodule


