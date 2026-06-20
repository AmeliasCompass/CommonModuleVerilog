//======================================================================================================

module CommonModule_16Daisy_Button_Module	
(
	HW_Simulator_in_Use,
	A_Test_Button_ShiftDat,
	X_One_Millisec_pulse,
	X_Time_Base_48k_pulse,
	X_512xClk,

	X_Button_Sh_H_Ld_L,
	X_Button_Shift_Clk,
	X_Button_0_Debounce,
	X_Button_1_Debounce,
	X_Button_2_Debounce,
	X_Button_3_Debounce,
	X_Button_0_Pressed_pulse,
	X_Button_1_Pressed_pulse,
	X_Button_2_Pressed_pulse,
	X_Button_3_Pressed_pulse
);    

	input			HW_Simulator_in_Use;
	input			A_Test_Button_ShiftDat;
	input			X_One_Millisec_pulse;
	input			X_Time_Base_48k_pulse;
	input			X_512xClk;

    output          X_Button_Sh_H_Ld_L;
    output          X_Button_Shift_Clk;
    output          X_Button_0_Debounce;
    output          X_Button_1_Debounce;
    output          X_Button_2_Debounce;
    output          X_Button_3_Debounce;
    output          X_Button_0_Pressed_pulse;
    output          X_Button_1_Pressed_pulse;
    output          X_Button_2_Pressed_pulse;
    output          X_Button_3_Pressed_pulse;

//	Template:
    //------------------------------------------------------------------------------------
/*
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

	wire			X_Test_Button_3;
	wire			X_Test_Button_2;
	wire			X_Test_Button_1;
	wire			X_Test_Button_0;

	wire	[3:0]	X_Dummy_ParDat;

	wire			X_Button_Sh_H_Ld_L;
	wire			X_Button_Shift_Clk;

	wire			X_Button_0_Debounce;
	wire			X_Button_0_Pressed_pulse;
	wire			X_Button_0_Released_pulse;
	wire			X_Button_0_Changed_pulse;

	wire			X_Button_1_Debounce;
	wire			X_Button_1_Pressed_pulse;
	wire			X_Button_1_Released_pulse;
	wire			X_Button_1_Changed_pulse;

	wire			X_Button_2_Debounce;
	wire			X_Button_2_Pressed_pulse;
	wire			X_Button_2_Released_pulse;
	wire			X_Button_2_Changed_pulse;

	wire			X_Button_3_Debounce;
	wire			X_Button_3_Pressed_pulse;
	wire			X_Button_3_Released_pulse;
	wire			X_Button_3_Changed_pulse;

    // Declarations for combinatorial assignments:
	// (none)

    //==================================================================================================
    // Wire Assignments:
	// (none)

    //==================================================================================================
    // Component Instantiations:
    
	ShiftReg_from_165s						#(8) 
	ShiftReg_from_165s 
	(
	    .A_SerDat_from_165					(A_Test_Button_ShiftDat),
	    .Capture_and_ShiftIn_Cmd_pulse		(X_One_Millisec_pulse),
	    .Shift_Clk_En_pulses				(X_Time_Base_48k_pulse),
		.Clk								(X_512xClk),	

		.ParDat_from_165s					(
												{	// This is the order in the actual layout:
													X_Test_Button_3,
													X_Test_Button_0,
													X_Test_Button_1,
													X_Test_Button_2,
													X_Dummy_ParDat[3:0]
												}
											),

	    .Shift_H_Ld_L_to_165				(X_Button_Sh_H_Ld_L),
	    .SerClk_165_Out						(X_Button_Shift_Clk)
	);    

    //------------------------------------------------------------------------------------

	Button_Debounce_Module
	Button_0_Debounce_Module
	(
		.HW_Use_TEST_Time_Constants			(HW_Simulator_in_Use),		
	    .A_Button_H							(X_Test_Button_0),
	    .X_One_Millisec_pulse				(X_One_Millisec_pulse),
		.X_Clock							(X_512xClk),
	    
		.X_Button_Debounce					(X_Button_0_Debounce),				
		.X_Debounced_Button_Pressed_pulse	(X_Button_0_Pressed_pulse),				
		.X_Debounced_Button_Released_pulse	(X_Button_0_Released_pulse),				
		.X_Debounced_Button_Changed_pulse	(X_Button_0_Changed_pulse)				
	);

    //------------------------------------------------------------------------------------

	Button_Debounce_Module
	Button_1_Debounce_Module
	(
		.HW_Use_TEST_Time_Constants			(HW_Simulator_in_Use),		
	    .A_Button_H							(X_Test_Button_1),
	    .X_One_Millisec_pulse				(X_One_Millisec_pulse),
		.X_Clock							(X_512xClk),
	    
		.X_Button_Debounce					(X_Button_1_Debounce),				
		.X_Debounced_Button_Pressed_pulse	(X_Button_1_Pressed_pulse),				
		.X_Debounced_Button_Released_pulse	(X_Button_1_Released_pulse),				
		.X_Debounced_Button_Changed_pulse	(X_Button_1_Changed_pulse)				
	);

    //------------------------------------------------------------------------------------

	Button_Debounce_Module
	Button_2_Debounce_Module
	(
		.HW_Use_TEST_Time_Constants			(HW_Simulator_in_Use),		
	    .A_Button_H							(X_Test_Button_2),
	    .X_One_Millisec_pulse				(X_One_Millisec_pulse),
		.X_Clock							(X_512xClk),
	    
		.X_Button_Debounce					(X_Button_2_Debounce),				
		.X_Debounced_Button_Pressed_pulse	(X_Button_2_Pressed_pulse),				
		.X_Debounced_Button_Released_pulse	(X_Button_2_Released_pulse),				
		.X_Debounced_Button_Changed_pulse	(X_Button_2_Changed_pulse)				
	);

    //------------------------------------------------------------------------------------

	Button_Debounce_Module
	Button_3_Debounce_Module
	(
		.HW_Use_TEST_Time_Constants			(HW_Simulator_in_Use),		
	    .A_Button_H							(X_Test_Button_3),
	    .X_One_Millisec_pulse				(X_One_Millisec_pulse),
		.X_Clock							(X_512xClk),
	    
		.X_Button_Debounce					(X_Button_3_Debounce),				
		.X_Debounced_Button_Pressed_pulse	(X_Button_3_Pressed_pulse),				
		.X_Debounced_Button_Released_pulse	(X_Button_3_Released_pulse),				
		.X_Debounced_Button_Changed_pulse	(X_Button_3_Changed_pulse)				
	);

    //==================================================================================================
    // Combinatorial Blocks:
    // (none)

    //==================================================================================================
    // Synchronous Blocks:
    // (none)
        
    //==================================================================================================

endmodule


