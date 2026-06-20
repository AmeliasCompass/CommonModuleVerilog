module CommonModule_16Daisy_LED_Module 
(
	HW_Simulator_in_Use,
	X_Time_Base_96k_pulse,
	X_One_Millisec_pulse,
	X_Digit_0_7seg,
	X_Digit_1_7seg,
	X_Digit_2_7seg,
	X_Digit_3_7seg,
	X_SpdNet_DN_Msg_Rx,
	X_SpdNet_DN_Msg_Tx,
	X_SpdNet_UP_Msg_Rx,
	X_SpdNet_UP_Msg_Tx,
	X_SpdNet_DN_LinkStatus_LED_Yel,
	X_SpdNet_DN_LinkStatus_LED_Grn,
	X_SpdNet_UP_LinkStatus_LED_Yel,
	X_SpdNet_UP_LinkStatus_LED_Grn,
	X_512xClk,

	X_LED_Power_Grn_d,
	X_SerDat_Out_E,
	X_ParDat_Stb_E,
	X_SerClk_Out_E,
	X_Test_SerDat_Out_A,
	X_Test_ParDat_Stb_A,
	X_Test_SerClk_Out_A
);    

	input			HW_Simulator_in_Use;
	input			X_Time_Base_96k_pulse;
	input			X_One_Millisec_pulse;
    input	[7:0]	X_Digit_0_7seg;
    input	[7:0]	X_Digit_1_7seg;
    input	[7:0]	X_Digit_2_7seg;
    input	[7:0]	X_Digit_3_7seg;
	input			X_SpdNet_DN_Msg_Rx;
	input			X_SpdNet_DN_Msg_Tx;
	input			X_SpdNet_UP_Msg_Rx;
	input			X_SpdNet_UP_Msg_Tx;
	input			X_SpdNet_DN_LinkStatus_LED_Yel;
	input			X_SpdNet_DN_LinkStatus_LED_Grn;
	input			X_SpdNet_UP_LinkStatus_LED_Yel;
	input			X_SpdNet_UP_LinkStatus_LED_Grn;
	input           X_512xClk;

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
	    .X_SpdNet_DN_Msg_Rx					(X_SpdNet_DN_Msg_Rx),
	    .X_SpdNet_DN_Msg_Tx					(X_SpdNet_DN_Msg_Tx),
	    .X_SpdNet_UP_Msg_Rx					(X_SpdNet_UP_Msg_Rx),
	    .X_SpdNet_UP_Msg_Tx					(X_SpdNet_UP_Msg_Tx),
		.X_SpdNet_DN_LinkStatus_LED_Yel		(X_SpdNet_DN_LinkStatus_LED_Yel),	
		.X_SpdNet_DN_LinkStatus_LED_Grn		(X_SpdNet_DN_LinkStatus_LED_Grn),	
		.X_SpdNet_UP_LinkStatus_LED_Yel		(X_SpdNet_UP_LinkStatus_LED_Yel),	
		.X_SpdNet_UP_LinkStatus_LED_Grn		(X_SpdNet_UP_LinkStatus_LED_Grn),	
		.X_512xClk							(X_512xClk),	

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

	`define			HW_Brightness_Code_BRIGHTEST		5'h 1F			 
	`define			HW_Brightness_Code_ALMOST_BRIGHTEST	5'h 1D			 
	`define			HW_Brightness_Code_DIM				5'h 19			 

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
    wire    [9:0]   X_Millisecond_Count;

	wire			X_SerDat_Out_E;
	wire			X_SerClk_Out_E;
	wire			X_ParDat_Stb_E;

	wire			X_Test_SerDat_Out_A;
	wire			X_Test_SerClk_Out_A;
	wire			X_Test_ParDat_Stb_A;

    // Declarations for Combinatorial Assignments:

	wire			X_LED_Power_Grn_d;
    
    //===================================================================================================
    // Wire Assignments:

	assign			X_LED_Power_Grn_d		=	(X_LED_Power_Grn_Normal);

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
		.X_Brightness_Level_A				(`HW_Brightness_Code_BRIGHTEST),
		.X_Brightness_Level_B				(`HW_Brightness_Code_ALMOST_BRIGHTEST),
		.X_Clock							(X_512xClk),
	    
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
		.clk								(X_512xClk),
	    
        .Q                                  (
                                                {
                                                    X_Blink_Count[17:0],
                                                    X_Brightness_Count[8:0]
                                                }
                                            )
	);

	//------------------------------------------------------------------------------------

	Counter_Variable_Width	#(10)
	X_Millisecond_Counter
	(
		.sres								(1'b 0),
		.ld_en								(1'b 0),
		.D									(10'h 000),
        .cnt_en                             (X_One_Millisec_pulse),
		.Up_H_Down_L						(1'b 1),		
		.clk								(X_512xClk),
	    
        .Q                                  (X_Millisecond_Count[9:0])
	);

    //------------------------------------------------------------------------------------

	ShiftReg_to_595s						#(8) 
	ShiftReg_to_SpdNet_LEDs 
	(
	    .Capture_and_ShiftOut_Cmd_pulse		(X_One_Millisec_pulse),

		.ParDat_In							(										// U501, LVC595:
												{									
													X_SpdNet_UP_Msg_Rx,				// QH
													X_SpdNet_UP_Msg_Tx,				// QG
													X_SpdNet_UP_LinkStatus_LED_Grn,	// QF
													X_SpdNet_UP_LinkStatus_LED_Yel,	// QE
													X_SpdNet_DN_Msg_Tx,				// QD
													X_SpdNet_DN_Msg_Rx,				// QC
													X_SpdNet_DN_LinkStatus_LED_Grn,	// QB
													X_SpdNet_DN_LinkStatus_LED_Yel	// QA		
												}
											),

	    .Shift_Clk_En_pulses				(X_Time_Base_96k_pulse),
		.Clk								(X_512xClk),	

	    .SerDat_595_Out						(X_SerDat_Out_E),
	    .ParDat_Stb_595_Out					(X_ParDat_Stb_E),
	    .SerClk_595_Out						(X_SerClk_Out_E)
	);    

    //------------------------------------------------------------------------------------

	ShiftReg_to_595s						#(32) 
	ShiftReg_to_Test_PCB 
	(
	    .Capture_and_ShiftOut_Cmd_pulse		(X_One_Millisec_pulse),

		.ParDat_In							(
												{
													X_Digit_3_7seg[6:2],	
													X_Digit_3_7seg[7],	
													X_Digit_3_7seg[1:0],
														
													X_Digit_2_7seg[6:2],	
													X_Digit_2_7seg[7],	
													X_Digit_2_7seg[1:0],
														
													X_Digit_1_7seg[6:2],	
													X_Digit_1_7seg[7],	
													X_Digit_1_7seg[1:0],
														
													X_Digit_0_7seg[6:2],	
													X_Digit_0_7seg[7],	
													X_Digit_0_7seg[1:0]
												}
											),

	    .Shift_Clk_En_pulses				(X_Time_Base_96k_pulse),
		.Clk								(X_512xClk),	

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


