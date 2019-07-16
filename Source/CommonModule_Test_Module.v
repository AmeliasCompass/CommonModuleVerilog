//======================================================================================================

module CommonModule_Test_Module	
(
	X_Button_0_Pressed_pulse,
	X_Button_1_Pressed_pulse,
	X_Button_2_Pressed_pulse,
	X_Button_3_Pressed_pulse,
	X_512x96k_1024x48k_Clk,

	X_Digit_0_7seg,
	X_Digit_1_7seg,
	X_Digit_2_7seg,
	X_Digit_3_7seg
);    

    input			X_Button_0_Pressed_pulse;
    input			X_Button_1_Pressed_pulse;
    input			X_Button_2_Pressed_pulse;
    input			X_Button_3_Pressed_pulse;
	input			X_512x96k_1024x48k_Clk;

    output	[6:0]	X_Digit_0_7seg;
    output	[6:0]	X_Digit_1_7seg;
    output	[6:0]	X_Digit_2_7seg;
    output	[6:0]	X_Digit_3_7seg;

//	Template:
    //------------------------------------------------------------------------------------
/*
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

	wire	[6:0]	X_Digit_0_7seg;
	wire	[6:0]	X_Digit_1_7seg;
	wire	[6:0]	X_Digit_2_7seg;
	wire	[6:0]	X_Digit_3_7seg;

    // Declarations for combinatorial assignments:
	// (none)

    //==================================================================================================
    // Wire Assignments:
	// (none)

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
		.clk								(X_512x96k_1024x48k_Clk),
	    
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
		.clk								(X_512x96k_1024x48k_Clk),
	    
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
		.clk								(X_512x96k_1024x48k_Clk),
	    
		.Q									(X_Digit_2_Hex[3:0])
	);

	//------------------------------------------------------------------------------------

	Counter_Variable_Width	#(4)
	X_Digit_3_Hex_Counter
	(
		.sres								(1'b 0),
		.ld_en								(1'b 0),
		.D									(4'h 0),
	    .cnt_en								(X_Button_3_Pressed_pulse),
		.Up_H_Down_L						(1'b 1),		
		.clk								(X_512x96k_1024x48k_Clk),
	    
		.Q									(X_Digit_3_Hex[3:0])
	);

	//------------------------------------------------------------------------------------

	Hex_4bit_to_7seg
	X_Digit_0_Hex_4bit_to_7seg
	(
	    .Input_Hex							(X_Digit_0_Hex[3:0]),
		.Suppress_Zero						(1'b 0),							
	    
	    .Output_Segment_A_d					(X_Digit_0_7seg[6]),
	    .Output_Segment_B_d					(X_Digit_0_7seg[5]),
	    .Output_Segment_C_d					(X_Digit_0_7seg[4]),
	    .Output_Segment_D_d					(X_Digit_0_7seg[3]),
	    .Output_Segment_E_d					(X_Digit_0_7seg[2]),
	    .Output_Segment_F_d					(X_Digit_0_7seg[1]),
	    .Output_Segment_G_d					(X_Digit_0_7seg[0])					
	);

	//------------------------------------------------------------------------------------

	Hex_4bit_to_7seg
	X_Digit_1_Hex_4bit_to_7seg
	(
	    .Input_Hex							(X_Digit_1_Hex[3:0]),
		.Suppress_Zero						(1'b 0),							
	    
	    .Output_Segment_A_d					(X_Digit_1_7seg[6]),
	    .Output_Segment_B_d					(X_Digit_1_7seg[5]),
	    .Output_Segment_C_d					(X_Digit_1_7seg[4]),
	    .Output_Segment_D_d					(X_Digit_1_7seg[3]),
	    .Output_Segment_E_d					(X_Digit_1_7seg[2]),
	    .Output_Segment_F_d					(X_Digit_1_7seg[1]),
	    .Output_Segment_G_d					(X_Digit_1_7seg[0])					
	);

	//------------------------------------------------------------------------------------

	Hex_4bit_to_7seg
	X_Digit_2_Hex_4bit_to_7seg
	(
	    .Input_Hex							(X_Digit_2_Hex[3:0]),
		.Suppress_Zero						(1'b 0),							
	    
	    .Output_Segment_A_d					(X_Digit_2_7seg[6]),
	    .Output_Segment_B_d					(X_Digit_2_7seg[5]),
	    .Output_Segment_C_d					(X_Digit_2_7seg[4]),
	    .Output_Segment_D_d					(X_Digit_2_7seg[3]),
	    .Output_Segment_E_d					(X_Digit_2_7seg[2]),
	    .Output_Segment_F_d					(X_Digit_2_7seg[1]),
	    .Output_Segment_G_d					(X_Digit_2_7seg[0])					
	);

	//------------------------------------------------------------------------------------

	Hex_4bit_to_7seg
	X_Digit_3_Hex_4bit_to_7seg
	(
	    .Input_Hex							(X_Digit_3_Hex[3:0]),
		.Suppress_Zero						(1'b 0),							
	    
	    .Output_Segment_A_d					(X_Digit_3_7seg[6]),
	    .Output_Segment_B_d					(X_Digit_3_7seg[5]),
	    .Output_Segment_C_d					(X_Digit_3_7seg[4]),
	    .Output_Segment_D_d					(X_Digit_3_7seg[3]),
	    .Output_Segment_E_d					(X_Digit_3_7seg[2]),
	    .Output_Segment_F_d					(X_Digit_3_7seg[1]),
	    .Output_Segment_G_d					(X_Digit_3_7seg[0])					
	);

    //==================================================================================================
    // Combinatorial Blocks:
    // (none)

    //==================================================================================================
    // Synchronous Blocks:
    // (none)
        
    //==================================================================================================

endmodule


