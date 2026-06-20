//======================================================================================================

// This module talks to the off-board Test PCB.  The Test PCB has four pushbuttons and four 7-segment displays.

//======================================================================================================

module CommonModule_16Daisy_Test_Module	
(
	X_Button_0_Debounce,
	X_Button_1_Debounce,
	X_Button_2_Debounce,
	X_Button_3_Debounce,
	X_Button_0_Pressed_pulse,
	X_Button_1_Pressed_pulse,
	X_Button_2_Pressed_pulse,
	X_Button_3_Pressed_pulse,
	X_Test_LinkProcess_En,
	X_UP_DaisyChain_Position,
	X_UP_Mode,
	X_DN_Mode,
	X_I_am_HOC,
	X_I_am_EOC,
	X_512xClk,

	X_Digit_0_7seg,
	X_Digit_1_7seg,
	X_Digit_2_7seg,
	X_Digit_3_7seg
);    

    input			X_Button_0_Debounce;
    input			X_Button_1_Debounce;
    input			X_Button_2_Debounce;
    input			X_Button_3_Debounce;
    input			X_Button_0_Pressed_pulse;
    input			X_Button_1_Pressed_pulse;
    input			X_Button_2_Pressed_pulse;
    input			X_Button_3_Pressed_pulse;
	input			X_Test_LinkProcess_En;
    input	[7:0]	X_UP_DaisyChain_Position;
    input	[3:0]	X_UP_Mode;
    input	[3:0]	X_DN_Mode;
    input			X_I_am_HOC;
    input			X_I_am_EOC;
	input			X_512xClk;

    output	[7:0]	X_Digit_0_7seg;
    output	[7:0]	X_Digit_1_7seg;
    output	[7:0]	X_Digit_2_7seg;
    output	[7:0]	X_Digit_3_7seg;

//	Template:
    //------------------------------------------------------------------------------------
/*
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
		.X_Test_LinkProcess_En				(X_Test_LinkProcess_En),	
		.X_UP_DaisyChain_Position			(X_UP_DaisyChain_Position[7:0]),
		.X_UP_Mode							(X_UP_Mode[3:0]),	
		.X_DN_Mode							(X_DN_Mode[3:0]),	
		.X_I_am_HOC							(X_I_am_HOC),
		.X_I_am_EOC							(X_I_am_EOC),
		.X_512xClk							(X_512xClk),	

		.X_Digit_0_7seg						(X_Digit_0_7seg[7:0]),	
		.X_Digit_1_7seg						(X_Digit_1_7seg[7:0]),	
		.X_Digit_2_7seg						(X_Digit_2_7seg[7:0]),	
		.X_Digit_3_7seg						(X_Digit_3_7seg[7:0])	
	);
*/
    //==================================================================================================
	// Include Files:
	// (none)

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

	wire	[3:0]	X_Digit_0_Hex;
	wire	[3:0]	X_Digit_1_Hex;
	wire	[3:0]	X_Digit_2_Hex;
	wire	[3:0]	X_Digit_3_Hex;

	wire	[7:0]	X_Digit_0_7seg;										// Even though bit [7] is combinatorial, must define bus in one place.
	wire	[7:0]	X_Digit_1_7seg;										// "
	wire	[7:0]	X_Digit_2_7seg;										// "
	wire	[7:0]	X_Digit_3_7seg;										// "

    // Declarations for combinatorial assignments:

    //==================================================================================================
    // Wire Assignments:

	// Decimal point of 7-segment displays on Test Board:
	assign		X_Digit_0_7seg[7]			=	X_I_am_HOC;
	assign		X_Digit_1_7seg[7]			=	X_I_am_EOC;
	assign		X_Digit_2_7seg[7]			=	X_Button_2_Debounce;
//	assign		X_Digit_3_7seg[7]			=	X_Button_3_Debounce;
	assign		X_Digit_3_7seg[7]			=	X_Test_LinkProcess_En;

    //==================================================================================================
    // Component Instantiations:
    
	Counter_Variable_Width	#(4)
	X_Digit_0_Hex_Counter
	(
		.sres								(1'b 0),
		.ld_en								(1'b 0),
		.D									(4'h 0),
	    .cnt_en								(X_Button_0_Pressed_pulse),
		.Up_H_Down_L						(1'b 1),		
		.clk								(X_512xClk),
	    
		.Q									(X_Digit_0_Hex[3:0])
	);

	//------------------------------------------------------------------------------------

	Counter_Variable_Width	#(4)
	X_Digit_1_Hex_Counter
	(
		.sres								(1'b 0),
		.ld_en								(1'b 0),
		.D									(4'h 0),
	    .cnt_en								(X_Button_1_Pressed_pulse),
		.Up_H_Down_L						(1'b 1),		
		.clk								(X_512xClk),
	    
		.Q									(X_Digit_1_Hex[3:0])
	);

	//------------------------------------------------------------------------------------

	Counter_Variable_Width	#(4)
	X_Digit_2_Hex_Counter
	(
		.sres								(1'b 0),
		.ld_en								(1'b 0),
		.D									(4'h 0),
	    .cnt_en								(X_Button_2_Pressed_pulse),
		.Up_H_Down_L						(1'b 1),		
		.clk								(X_512xClk),
	    
		.Q									(X_Digit_2_Hex[3:0])
	);

	//------------------------------------------------------------------------------------

	Counter_Variable_Width	#(4)
	X_Digit_3_Hex_Counter
	(
		.sres								(1'b 0),
		.ld_en								(1'b 0),
		.D									(4'h 0),
//	    .cnt_en								(X_Button_3_Pressed_pulse),
	    .cnt_en								(1'b 0),
		.Up_H_Down_L						(1'b 1),		
		.clk								(X_512xClk),
	    
		.Q									(X_Digit_3_Hex[3:0])
	);

	//------------------------------------------------------------------------------------

	Hex_4bit_to_7seg
	X_Digit_0_Hex_4bit_to_7seg
	(
	    .Input_Hex							(X_UP_Mode[3:0]),
		.Suppress_Zero						(1'b 0),							
	    
	    .Output_Segment_A_d					(X_Digit_0_7seg[0]),
	    .Output_Segment_B_d					(X_Digit_0_7seg[1]),
	    .Output_Segment_C_d					(X_Digit_0_7seg[2]),
	    .Output_Segment_D_d					(X_Digit_0_7seg[3]),
	    .Output_Segment_E_d					(X_Digit_0_7seg[4]),
	    .Output_Segment_F_d					(X_Digit_0_7seg[5]),
	    .Output_Segment_G_d					(X_Digit_0_7seg[6])					
	);

	//------------------------------------------------------------------------------------

	Hex_4bit_to_7seg
	X_Digit_1_Hex_4bit_to_7seg
	(
	    .Input_Hex							(X_DN_Mode[3:0]),
		.Suppress_Zero						(1'b 0),							
	    
	    .Output_Segment_A_d					(X_Digit_1_7seg[0]),
	    .Output_Segment_B_d					(X_Digit_1_7seg[1]),
	    .Output_Segment_C_d					(X_Digit_1_7seg[2]),
	    .Output_Segment_D_d					(X_Digit_1_7seg[3]),
	    .Output_Segment_E_d					(X_Digit_1_7seg[4]),
	    .Output_Segment_F_d					(X_Digit_1_7seg[5]),
	    .Output_Segment_G_d					(X_Digit_1_7seg[6])					
	);

	//------------------------------------------------------------------------------------

	Hex_4bit_to_7seg
	X_Digit_2_Hex_4bit_to_7seg
	(
//	    .Input_Hex							(X_Digit_2_Hex[3:0]),
	    .Input_Hex							(X_UP_DaisyChain_Position[3:0]),
		.Suppress_Zero						(1'b 0),							
	    
	    .Output_Segment_A_d					(X_Digit_2_7seg[0]),
	    .Output_Segment_B_d					(X_Digit_2_7seg[1]),
	    .Output_Segment_C_d					(X_Digit_2_7seg[2]),
	    .Output_Segment_D_d					(X_Digit_2_7seg[3]),
	    .Output_Segment_E_d					(X_Digit_2_7seg[4]),
	    .Output_Segment_F_d					(X_Digit_2_7seg[5]),
	    .Output_Segment_G_d					(X_Digit_2_7seg[6])					
	);

	//------------------------------------------------------------------------------------

	Hex_4bit_to_7seg
	X_Digit_3_Hex_4bit_to_7seg
	(
	    .Input_Hex							(X_Digit_3_Hex[3:0]),
		.Suppress_Zero						(1'b 0),							
	    
	    .Output_Segment_A_d					(X_Digit_3_7seg[0]),
	    .Output_Segment_B_d					(X_Digit_3_7seg[1]),
	    .Output_Segment_C_d					(X_Digit_3_7seg[2]),
	    .Output_Segment_D_d					(X_Digit_3_7seg[3]),
	    .Output_Segment_E_d					(X_Digit_3_7seg[4]),
	    .Output_Segment_F_d					(X_Digit_3_7seg[5]),
	    .Output_Segment_G_d					(X_Digit_3_7seg[6])					
	);

    //==================================================================================================
    // Combinatorial Blocks:
    // (none)

    //==================================================================================================
    // Synchronous Blocks:
    // (none)
        
    //==================================================================================================

endmodule


