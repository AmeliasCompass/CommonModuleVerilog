//======================================================================================================

module CommonModule_Free_Running_Clock_Module 
(
    XTAL_256x96k_512x48k_Pin,

	X_512x96k_1024x48k_Clk,
	X_Time_Base_768k_pulse,
	X_Time_Base_384k_pulse,
	X_Time_Base_192k_pulse,
	X_Time_Base_96k_pulse,
	X_Time_Base_48k_pulse,
	X_Time_Base_24k_pulse,
	X_One_Millisec_pulse,
	X_One_Millisec_Toggle,
	X_Hundredth_Second_pulse,
	X_Tenth_Second_pulse,
	X_Half_Second_pulse,
	X_Half_Second_Toggle,
	X_Two_Second_pulse,
	X_PowerUp_Init_pulse_d,
	X_Clock_Tick_Number													// Test
);    

//	parameter		Simulator_in_Use		= 1'b 0;					// Default is 0, but this will
//																		// be set to 1 by the simulator.

    input			XTAL_256x96k_512x48k_Pin;

    output			X_512x96k_1024x48k_Clk;
	output			X_Time_Base_768k_pulse;
	output			X_Time_Base_384k_pulse;
	output			X_Time_Base_192k_pulse;
	output			X_Time_Base_48k_pulse;
	output			X_Time_Base_96k_pulse;
	output			X_Time_Base_24k_pulse;
	output			X_One_Millisec_pulse;
	output			X_One_Millisec_Toggle;
	output			X_Hundredth_Second_pulse;
	output			X_Tenth_Second_pulse;
	output			X_Half_Second_pulse;
	output			X_Half_Second_Toggle;
	output			X_Two_Second_pulse;
	output			X_PowerUp_Init_pulse_d;
//	output	[8:0]	X_Clock_Tick_Number;								// Test
//	output	[9:0]	X_Clock_Tick_Number;								// Test
	output	[10:0]	X_Clock_Tick_Number;								// Test
//	output	[11:0]	X_Clock_Tick_Number;								// Test

	// Template:
    //==================================================================================================
/*
	CommonModule_Free_Running_Clock_Module 
	CommonModule_Free_Running_Clock_Module 
	(
		.XTAL_256x96k_512x48k_Pin			(XTAL_256x96k_512x48k_Pin),	

	    .X_512x96k_1024x48k_Clk				(X_512x96k_1024x48k_Clk),
	    .X_Time_Base_768k_pulse				(X_Time_Base_768k_pulse),
	    .X_Time_Base_384k_pulse				(X_Time_Base_384k_pulse),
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
	    .X_Clock_Tick_Number				(X_Clock_Tick_Number[8:0])	// Test
	);    
*/
    //==================================================================================================
	// Include Files:

//	`include        "c:/Saves/MultiApp_Projects/Amelias_Compass/ControllerHub8/Verilog/ControllerHub8_Verilog_Rev_1_4/Source/ControllerHub8_Includes.v"

    //==================================================================================================
    // Register Declarations:
    
    // Flip-flops, i.e., outputs of synchronous blocks:
    // (none)

    // Outputs of combinatorial blocks:
    // (none)
            
    //==================================================================================================
    // Wire Declarations:
    
    // Outputs of instantiated modules:

	//	DCM_Module: 		
	wire			clknub;
	wire			X_512x96k_1024x48k_Clk_unbuff;
	wire			clk_fb;
	wire			X_512x96k_1024x48k_Clk;

//	wire	[8:0]	X_Clock_Tick_Number;
//	wire	[9:0]	X_Clock_Tick_Number;
	wire	[10:0]	X_Clock_Tick_Number;
//	wire	[11:0]	X_Clock_Tick_Number;

	wire			X_Time_Base_768k_pulse;
	wire			X_Time_Base_384k_pulse;
	wire			X_Time_Base_192k_pulse;
	wire			X_Time_Base_96k_pulse;
	wire			X_Time_Base_48k_pulse;
	wire			X_Time_Base_24k_pulse;

	wire	[6:0]	X_One_Millisec_Count;
	wire	[3:0]	X_Hundredth_Second_Count;
	wire	[3:0]	X_Tenth_Second_Count;
	wire	[2:0]	X_Half_Second_Count;
	wire	[1:0]	X_Two_Second_Count;

	wire			X_One_Millisec_pulse;
	wire			X_Half_Second_pulse;
	wire			X_Half_Second_Toggle;
	wire			X_Two_Second_pulse;

	wire			X_PowerUp_Delay;
	wire			X_PowerUp_Init_pulse_d;

    //------------------------------------------------------------------------------------
    // Declarations for combinatorial assignments:

//	wire			X_Time_Base_192k_pulse_d;
//	wire			X_Time_Base_96k_pulse_d;
	wire			X_One_Millisec_pulse_d;
	wire			X_Tenth_Second_pulse_d;
	wire			X_Hundredth_Second_pulse_d;
	wire			X_Half_Second_pulse_d;
	wire			X_Two_Second_pulse_d;

    //==================================================================================================
    // Wire Assignments:

//	assign			X_Time_Base_192k_pulse_d	
//											=	(X_Clock_Tick_Number[7:0] == 8'h FE);

//	assign			X_Time_Base_96k_pulse_d	=	(X_Clock_Tick_Number[8:0] == 9'h 1FE);

	assign			X_One_Millisec_pulse_d	=	(
													(X_Clock_Tick_Number[8:0] == 9'h 1FE)	// X_Time_Base_96k_pulse_d 
													& 
													(X_One_Millisec_Count[6:0] == 7'h 5F)
												);	// 2 msec / 96000 = 192 = 0xC0

	assign			X_One_Millisec_Toggle	=	X_One_Millisec_Count[6];

	assign			X_Hundredth_Second_pulse_d	
											=	(
													X_One_Millisec_pulse_d 
													& 
													(X_Hundredth_Second_Count[3:0] == 4'h 9)
												);	

	assign			X_Tenth_Second_pulse_d	=	(
													X_One_Millisec_pulse_d 
													& 
													(X_Tenth_Second_Count[3:0] == 4'h 09)
												);
													
	assign			X_Half_Second_pulse_d	=	(
													X_One_Millisec_pulse_d 
													& 
													(X_Half_Second_Count[2:0] == 3'h 4)
												);	

	assign			X_Two_Second_pulse_d	=	(
													X_Half_Second_pulse_d 
													& 
													(X_Two_Second_Count[1:0] == 2'h 3)
												);	

    //==================================================================================================
    // Component Instantiations:
    
	DCM_SP
	DCM_SP_INST
	(
		.RST								(1'b0),
		.CLKIN								(XTAL_256x96k_512x48k_Pin),
		.CLKFB								(clk_fb),
		.PSEN								(1'b 0),
		.PSINCDEC							(1'b 0),
		.PSCLK								(1'b 0),
		.DSSEN								(1'b 0),


		.CLK0								(clknub),
		.CLK90								(),
		.CLK180								(),
		.CLK270								(),
		.CLKDV								(),
		.CLK2X								(X_512x96k_1024x48k_Clk_unbuff),
		.CLK2X180							(),
		.CLKFX								(),
		.CLKFX180							(),
		.STATUS								(),
		.LOCKED								(),
		.PSDONE								()
    );

//	defparam	DCM_SP_INST.CLKIN_DIVIDE_BY_2	=	"FALSE";
//	defparam	DCM_SP_INST.CLKIN_PERIOD		=	15.000;

    //------------------------------------------------------------------------------------

	BUFG
	Clock_Feedback_Buffer
	(
		.I									(clknub),

		.O									(clk_fb) 
	);

    //------------------------------------------------------------------------------------

	BUFG
	Clock_2x_Buffer
	(
		.I									(X_512x96k_1024x48k_Clk_unbuff),

		.O									(X_512x96k_1024x48k_Clk) 
	);

	//------------------------------------------------------------------------------------

//	Counter_Variable_Width	#(9)
//	Counter_Variable_Width	#(10)
	Counter_Variable_Width	#(11)
//	Counter_Variable_Width	#(12)
	X_Clock_Tick_Number_Counter
	(
		.sres								(1'b 0),
		.ld_en								(1'b 0),
//		.D									(9'h 000),
//		.D									(10'h 000),
		.D									(11'h 000),
//		.D									(12'h 000),
	    .cnt_en								(1'b 1),
		.Up_H_Down_L						(1'b 1),		
		.clk								(X_512x96k_1024x48k_Clk),
	    
//		.Q									(X_Clock_Tick_Number[8:0])	// Counts to 511 & rolls over, which is 1x of 96k sample rate
//		.Q									(X_Clock_Tick_Number[9:0])	// Counts to 1023 & rolls over, which is 48k sample rate
		.Q									(X_Clock_Tick_Number[10:0])	// Counts to 2047 & rolls over, which is 24k sample rate
//		.Q									(X_Clock_Tick_Number[11:0])	// Counts to 4095 & rolls over, which is 12k sample rate
	);

    //------------------------------------------------------------------------------------

	Register_Variable_Width	#(1)
    X_Time_Base_768k_pulse_FF 
    (
		.sres								(1'b 0),
		.ld_en								(1'b 1),
		.D									(X_Clock_Tick_Number[5:0] == 6'h 3E),	// X_Time_Base_384k_pulse_d
        .clk            					(X_512x96k_1024x48k_Clk),

        .Q            						(X_Time_Base_768k_pulse)				// Coincident with highest clock tick # before rollover
	);

    //------------------------------------------------------------------------------------

	Register_Variable_Width	#(1)
    X_Time_Base_384k_pulse_FF 
    (
		.sres								(1'b 0),
		.ld_en								(1'b 1),
		.D									(X_Clock_Tick_Number[6:0] == 7'h 7E),	// X_Time_Base_384k_pulse_d
        .clk            					(X_512x96k_1024x48k_Clk),

        .Q            						(X_Time_Base_384k_pulse)				// Coincident with highest clock tick # before rollover
	);

    //------------------------------------------------------------------------------------

	Register_Variable_Width	#(1)
    X_Time_Base_192k_pulse_FF 
    (
		.sres								(1'b 0),
		.ld_en								(1'b 1),
		.D									(X_Clock_Tick_Number[7:0] == 8'h FE),	// X_Time_Base_192k_pulse_d
        .clk            					(X_512x96k_1024x48k_Clk),

        .Q            						(X_Time_Base_192k_pulse)				// Coincident with highest clock tick # before rollover
	);

    //------------------------------------------------------------------------------------

	Register_Variable_Width	#(1)
    X_Time_Base_96k_pulse_FF 
    (
		.sres								(1'b 0),
		.ld_en								(1'b 1),
		.D									(X_Clock_Tick_Number[8:0] == 9'h 1FE),	// X_Time_Base_96k_pulse_d
        .clk            					(X_512x96k_1024x48k_Clk),

        .Q            						(X_Time_Base_96k_pulse)					// Coincident with highest clock tick # before rollover
	);

    //------------------------------------------------------------------------------------

	Register_Variable_Width	#(1)
    X_Time_Base_48k_pulse_FF 
    (
		.sres								(1'b 0),
		.ld_en								(1'b 1),
		.D									(X_Clock_Tick_Number[9:0] == 10'h 3FE),	// X_Time_Base_48k_pulse_d
        .clk            					(X_512x96k_1024x48k_Clk),

        .Q            						(X_Time_Base_48k_pulse)					// Coincident with highest clock tick # before rollover
	);

    //------------------------------------------------------------------------------------

	Register_Variable_Width	#(1)
    X_Time_Base_24k_pulse_FF 
    (
		.sres								(1'b 0),
		.ld_en								(1'b 1),
		.D									(X_Clock_Tick_Number[10:0] == 11'h 7FE),	// X_Time_Base_24k_pulse_d
        .clk            					(X_512x96k_1024x48k_Clk),

        .Q            						(X_Time_Base_24k_pulse)					// Coincident with highest clock tick # before rollover
	);

    //------------------------------------------------------------------------------------

	Counter_Variable_Width	#(7)
	X_One_Millisec_Counter
	(
		.sres								(X_One_Millisec_pulse_d),
		.ld_en								(1'b 0),
		.D									(7'h 00),
	    .cnt_en								(X_Time_Base_96k_pulse),	
		.Up_H_Down_L						(1'b 1),		
		.clk								(X_512x96k_1024x48k_Clk),
	    
		.Q									(X_One_Millisec_Count[6:0])				// This counter increments in same clock tick Clock_Tick_Num
																					// rolls over.				
	);

    //------------------------------------------------------------------------------------

	Counter_Variable_Width	#(4)
	X_Hundredth_Second_Counter
	(
		.sres								(X_Hundredth_Second_pulse_d),
		.ld_en								(1'b 0),
		.D									(4'h 0),
	    .cnt_en								(X_One_Millisec_pulse_d),
		.Up_H_Down_L						(1'b 1),		
		.clk								(X_512x96k_1024x48k_Clk),
	    
		.Q									(X_Hundredth_Second_Count[3:0])
	);

    //------------------------------------------------------------------------------------

	Counter_Variable_Width	#(4)
	X_Tenth_Second_Counter
	(
		.sres								(X_Tenth_Second_pulse_d),
		.ld_en								(1'b 0),
		.D									(4'h 0),
	    .cnt_en								(X_Hundredth_Second_pulse_d),
		.Up_H_Down_L						(1'b 1),		
		.clk								(X_512x96k_1024x48k_Clk),
	    
		.Q									(X_Tenth_Second_Count[3:0])
	);

    //------------------------------------------------------------------------------------

	Counter_Variable_Width	#(3)
	X_Half_Second_Counter
	(
		.sres								(X_Half_Second_pulse_d),
		.ld_en								(1'b 0),
		.D									(3'h 0),
	    .cnt_en								(X_Tenth_Second_pulse_d),
		.Up_H_Down_L						(1'b 1),		
		.clk								(X_512x96k_1024x48k_Clk),
	    
		.Q									(X_Half_Second_Count[2:0])
	);

    //------------------------------------------------------------------------------------

	Counter_Variable_Width	#(2)
	X_Two_Second_Counter
	(
		.sres								(1'b 0),
		.ld_en								(1'b 0),
		.D									(2'h 0),
	    .cnt_en								(X_Half_Second_pulse_d),
		.Up_H_Down_L						(1'b 1),		
		.clk								(X_512x96k_1024x48k_Clk),
	    
		.Q									(X_Two_Second_Count[1:0])
	);

    //------------------------------------------------------------------------------------

	Register_Variable_Width	#(5)
    X_One_Millisec_pulse_FF 
    (
		.sres								(1'b 0),
		.ld_en								(1'b 1),

		.D									(
												{
													X_One_Millisec_pulse_d,
													X_Hundredth_Second_pulse_d,
													X_Tenth_Second_pulse_d,
													X_Half_Second_pulse_d,
													X_Two_Second_pulse_d
												}
											),

        .clk            					(X_512x96k_1024x48k_Clk),

		.Q									(
												{
													X_One_Millisec_pulse,
													X_Hundredth_Second_pulse,
													X_Tenth_Second_pulse,
													X_Half_Second_pulse,
													X_Two_Second_pulse
												}
											)
	);

	//--------------------------------------------------------------------------------------------------

	Register_Variable_Width	#(1)
	Register_Variable_Width
	(
		.sres								(1'b 0),
		.ld_en								(X_Half_Second_pulse),
		.D									(!X_Half_Second_Toggle),
		.clk								(X_512x96k_1024x48k_Clk),
	    
		.Q									(X_Half_Second_Toggle)
	);

    //------------------------------------------------------------------------------------

	ShiftReg_Variable_Length	#(3)
	X_PowerUp_Delay_reg	
	(
	    .sres								(1'b 0),
		.ld_en								(1'b 0),		
		.D									(3'h 0),
//		.shift_en							(X_Time_Base_96k_pulse),
		.shift_en							(1'b 1),
		.MSB_Out_First						(1'b 1),		
	    .Ser_In								(1'b 1),
		.clk								(X_512x96k_1024x48k_Clk),

		.Q									(),
	    .MSB_Out							(X_PowerUp_Delay),
	    .LSB_Out							()
	);

    //------------------------------------------------------------------------------------

	LeadEdge_Variable_Width	#(1)
	X_PowerUp_Init_pulse_FF
	(
		.sres								(1'b 0),		
		.ld_en 								(1'b 1),		
		.Level_In							(X_PowerUp_Delay),
		.clk								(X_512x96k_1024x48k_Clk),
	    
		.Pulse_Out_d						(X_PowerUp_Init_pulse_d)
	);

    //==================================================================================================
    // Combinatorial Blocks:
    // (none)

    //==================================================================================================
    // Synchronous Blocks:
    // (none)
        
    //==================================================================================================

endmodule
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             