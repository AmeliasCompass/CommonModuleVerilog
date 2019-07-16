//======================================================================================================

`timescale  1 ns  /  10 ps

module   CmmonModule_TestBench
(
);

    //==================================================================================================
    // Task File Includes:
    
//	`include        "c:/Saves/MultiApp_Projects/Amelias_Compass/Slices/CommonModule/Verilog/CommonModule_Verilog_Rev_1_0/Test_Benches/Task_Files/ControllerHub8_CP_Generic_Tasks.v"

    //==================================================================================================
    // Register Declarations:
    
    // Flip-Flops in synchronous blocks:
    // (None)
    
    // Outputs of combinatorial blocks:
    // (None)
	       
    // Outputs of waveform generators (i.e., "Initial" blocks):

	reg		CommonModule_XTAL_256x96k;

    //==================================================================================================
    // Wire Declarations:
    
    // Outputs of instantiated modules:

	wire			X_Button_Sh_H_Ld_L;
	wire			X_Button_Shift_Clk;

	wire			A_Button_ShiftDat;

	// CommonModule_Top:
    // (None)

    // Declarations for combinatorial assignments:
    // (None)

    //==================================================================================================
    // Wire Assignments:
    // (None)

    //==================================================================================================
    // Component Instantiations:

	CommonModule_Top	#(1'b 1) 
	CommonModule_Top 
	(
		.A_Button_ShiftDat					(A_Button_ShiftDat),	
		.XTAL_256x96k_512x48k_Pin			(CommonModule_XTAL_256x96k),	

	    .LED_Power_A						(),										
	    .X_SerDat_Out_E						(),										
	    .X_ParDat_Stb_E						(),										
	    .X_SerClk_Out_E						(),										
	    .X_Test_SerDat_Out_A				(),										
	    .X_Test_ParDat_Stb_A				(),										
	    .X_Test_SerClk_Out_A				(),										
	    .X_Button_Sh_H_Ld_L					(X_Button_Sh_H_Ld_L),										
	    .X_Button_Shift_Clk					(X_Button_Shift_Clk),										
	    .Test_Point_1						(),
	    .Test_Point_2						(),
	    .Test_Point_3						(),
	    .Test_Point_4						()
	);    

	//------------------------------------------------------------------------------------

	ShiftReg_Variable_Length	#(8)
	ShiftReg_Variable_Length
	(
		.sres								(1'b 0),
		.ld_en								(!X_Button_Sh_H_Ld_L),
		.D									(8'h 5A),
		.shift_en							(X_Button_Sh_H_Ld_L),
		.MSB_Out_First						(1'b 1),		
	    .Ser_In								(1'b 0),
		.clk								(X_Button_Shift_Clk),
	    
		.Q									(),
	    .MSB_Out							(A_Button_ShiftDat),
	    .LSB_Out							()
	);

    //==================================================================================================
    // Combinatorial Blocks:
    // (none)

    //==================================================================================================
    // Synchronous Blocks:
    // (none)

    //==================================================================================================
    // Waveform Generators:

	initial 
	begin

		CommonModule_XTAL_256x96k			= 1'b 0;

		#100;
		forever
		begin
			#20.345	// 24.576 MHz
			CommonModule_XTAL_256x96k		= !CommonModule_XTAL_256x96k;
		end

	end
              
    //==================================================================================================
    // Post-Operation Checks:
    // (none)
    
    //==================================================================================================

endmodule





