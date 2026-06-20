//======================================================================================================

`timescale  1 ns  /  1 ps

module   CommonModule_16Daisy_TestBench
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

	reg		DEV0_XTAL_256x;											// Head of Chain
	reg		DEV1_XTAL_256x;											// Middle of Chain
	reg		DEV2_XTAL_256x;											// End of Chain
	reg		DEV3_XTAL_256x;											// End of Chain

	reg		DEV1_UP_PLL512x;
	reg		DEV2_UP_PLL512x_DEV0_HOC;
	reg		DEV2_UP_PLL512x_DEV1_HOC;
	reg		DEV3_UP_PLL512x_DEV0_HOC;
	reg		DEV3_UP_PLL512x_DEV1_HOC;

	reg		HotPlug_Test_En;
//	reg		DEV1_Gate_H_DEV3_Gate_L;
	reg		DEV1_Gate;
	reg		DEV2_Gate;
	reg		DEV3_Gate;

    //==================================================================================================
    // Wire Declarations:
    
    // Outputs of instantiated modules:

	wire			SpdNet_0_to_1_BPM_Start;
	wire			SpdNet_0_to_1_BPM_End;

	wire			DEV1_RR_UP_Imp512xClk;
	wire			SpdNet_1_to_0_BPM_Start;
	wire			SpdNet_1_to_0_BPM_End;

	wire			SpdNet_1_to_2_BPM_Start;
	wire			SpdNet_1_to_2_BPM_End;

	wire			DEV2_RR_UP_Imp512xClk;
	wire			SpdNet_2_to_1_BPM_Start;
	wire			SpdNet_2_to_1_BPM_End;

	wire			SpdNet_2_to_3_BPM_Start;
	wire			SpdNet_2_to_3_BPM_End;

	wire			DEV3_RR_UP_Imp512xClk;
	wire			SpdNet_3_to_2_BPM_Start;
	wire			SpdNet_3_to_2_BPM_End;

	wire	[9:0]	DEV1_UP_Imp_Count;
	wire	[9:0]	DEV2_UP_Imp_Count;
	wire	[9:0]	DEV3_UP_Imp_Count;

    // Declarations for combinatorial assignments:
    // (None)

    //==================================================================================================
    // Wire Assignments:
    // (None)

    //==================================================================================================
    // Component Instantiations:

	CommonModule_16Daisy_Top	#(1'b 1) 
	DEV0 
	(
		.A_Test_Button_ShiftDat				(1'b 0),
		.A_UP_BPM_Rx						(1'b 0),	
//		.A_DN_BPM_Rx						(HotPlug_Test_En ? (SpdNet_1_to_0_BPM_End & DEV1_Gate) : SpdNet_1_to_0_BPM_End),	
		.A_DN_BPM_Rx						(SpdNet_1_to_0_BPM_End),	
		.A_UP_PLL512x						(1'b 0),	
		.XTAL_256x_Pin						(DEV0_XTAL_256x),	

		.RR_UP_Imp512xClk					(),
		.SH_UP_BPM_Tx						(),
		.SH_DN_BPM_Tx						(SpdNet_0_to_1_BPM_Start),
		.X_LED_Power_Grn_d					(),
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
	    .Test_Point_4						(),										// Test
	    .Close_Test_Point_B5				()										// Test
	);
	    
	//------------------------------------------------------------------------------------

	Cable_Delay	#(43)
	Cable_Delay_0_to_1
	(
		.Cable_Input						(SpdNet_0_to_1_BPM_Start),
		.Cable_Output						(SpdNet_0_to_1_BPM_End)
	);

	Cable_Delay	#(43)
	Cable_Delay_1_to_0
	(
		.Cable_Input						(SpdNet_1_to_0_BPM_Start),
		.Cable_Output						(SpdNet_1_to_0_BPM_End)
	);

	//------------------------------------------------------------------------------------

	CommonModule_16Daisy_Top	#(1'b 1) 
	DEV1 
	(
		.A_Test_Button_ShiftDat				(1'b 0),
		.A_UP_BPM_Rx						(HotPlug_Test_En ? (SpdNet_0_to_1_BPM_End & DEV1_Gate) : SpdNet_0_to_1_BPM_End),	
		.A_DN_BPM_Rx						(SpdNet_2_to_1_BPM_End & DEV2_Gate),	
			
		.A_UP_PLL512x						(
												(HotPlug_Test_En & !DEV1_Gate)
												?
												1'b 0
												:
												DEV1_UP_PLL512x
											),
			
		.XTAL_256x_Pin						(DEV1_XTAL_256x),	

		.RR_UP_Imp512xClk					(DEV1_RR_UP_Imp512xClk),
		.SH_UP_BPM_Tx						(SpdNet_1_to_0_BPM_Start),
		.SH_DN_BPM_Tx						(SpdNet_1_to_2_BPM_Start),
		.X_LED_Power_Grn_d					(),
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
	    .Test_Point_4						(),										// Test
	    .Close_Test_Point_B5				()										// Test
	);

	//------------------------------------------------------------------------------------

	Cable_Delay	#(67)
	Cable_Delay_1_to_2
	(
		.Cable_Input						(SpdNet_1_to_2_BPM_Start),
		.Cable_Output						(SpdNet_1_to_2_BPM_End)
	);

	Cable_Delay	#(67)
	Cable_Delay_2_to_1
	(
		.Cable_Input						(SpdNet_2_to_1_BPM_Start),
		.Cable_Output						(SpdNet_2_to_1_BPM_End)
	);

    //------------------------------------------------------------------------------------

	CommonModule_16Daisy_Top	#(1'b 1) 
	DEV2 
	(
		.A_Test_Button_ShiftDat				(1'b 0),
		.A_UP_BPM_Rx						(SpdNet_1_to_2_BPM_End & DEV2_Gate),	
		.A_DN_BPM_Rx						(HotPlug_Test_En ? (SpdNet_3_to_2_BPM_End & DEV3_Gate) : SpdNet_3_to_2_BPM_End),
			
		.A_UP_PLL512x						(
												(HotPlug_Test_En & !DEV1_Gate)
												?
												DEV2_UP_PLL512x_DEV1_HOC
												:
												DEV2_UP_PLL512x_DEV0_HOC
											),
			
		.XTAL_256x_Pin						(DEV2_XTAL_256x),	

		.RR_UP_Imp512xClk					(DEV2_RR_UP_Imp512xClk),
		.SH_UP_BPM_Tx						(SpdNet_2_to_1_BPM_Start),
		.SH_DN_BPM_Tx						(SpdNet_2_to_3_BPM_Start),
		.X_LED_Power_Grn_d					(),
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
	    .Test_Point_4						(),										// Test
	    .Close_Test_Point_B5				()										// Test
	);

	//------------------------------------------------------------------------------------

	Cable_Delay	#(27)
	Cable_Delay_2_to_3
	(
		.Cable_Input						(SpdNet_2_to_3_BPM_Start),
		.Cable_Output						(SpdNet_2_to_3_BPM_End)
	);

	Cable_Delay	#(27)
	Cable_Delay_3_to_2
	(
		.Cable_Input						(SpdNet_3_to_2_BPM_Start),
		.Cable_Output						(SpdNet_3_to_2_BPM_End)
	);

    //------------------------------------------------------------------------------------

	CommonModule_16Daisy_Top	#(1'b 1) 
	DEV3 
	(
		.A_Test_Button_ShiftDat				(1'b 0),
		.A_UP_BPM_Rx						(HotPlug_Test_En ? (SpdNet_2_to_3_BPM_End & DEV3_Gate) : SpdNet_2_to_3_BPM_End),	
		.A_DN_BPM_Rx						(1'b 0),	
			
		.A_UP_PLL512x						(
												(HotPlug_Test_En & !DEV1_Gate)
												?
												DEV3_UP_PLL512x_DEV1_HOC
												:
												DEV3_UP_PLL512x_DEV0_HOC
											),
			
		.XTAL_256x_Pin						(DEV3_XTAL_256x),	

		.RR_UP_Imp512xClk					(DEV3_RR_UP_Imp512xClk),
		.SH_UP_BPM_Tx						(SpdNet_3_to_2_BPM_Start),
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
	    .Test_Point_1						(),										// Test
	    .Test_Point_2						(),										// Test
	    .Test_Point_3						(),										// Test
	    .Test_Point_4						(),										// Test
	    .Close_Test_Point_B5				()										// Test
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

		DEV0_XTAL_256x			= 1'b 0;

		#100;
		forever
		begin
			#20.346	// 24.5150 MHz
			DEV0_XTAL_256x		= !DEV0_XTAL_256x;
		end

	end
              
    //------------------------------------------------------------------------------------

	initial 
	begin

		DEV1_XTAL_256x			= 1'b 0;

		#100;
		forever
		begin
			#20.336	// 24.587 MHz
			DEV1_XTAL_256x		= !DEV1_XTAL_256x;
		end

	end
              
    //------------------------------------------------------------------------------------

	initial 
	begin

		DEV2_XTAL_256x			= 1'b 0;

		#100;
		forever
		begin
			#20.355	// 24.563 MHz
			DEV2_XTAL_256x		= !DEV2_XTAL_256x;
		end

	end
              
    //------------------------------------------------------------------------------------

	initial 
	begin

		DEV3_XTAL_256x			= 1'b 0;

		#100;
		forever
		begin
			#20.34	// ??? MHz
			DEV3_XTAL_256x		= !DEV3_XTAL_256x;
		end

	end
              
    //------------------------------------------------------------------------------------
    //------------------------------------------------------------------------------------

	Counter_Variable_Width	#(10)
	DEV1_UP_Imp_Counter
	(
		.sres								(1'b 0),
		.ld_en								(1'b 0),
		.D									(10'h 000),
	    .cnt_en								(1'b 1),
		.Up_H_Down_L						(1'b 1),		
		.clk								(DEV1_RR_UP_Imp512xClk),
	    
		.Q									(DEV1_UP_Imp_Count[9:0])
	);

	initial 
	begin

		DEV1_UP_PLL512x			= 1'b 0;

		wait					(DEV1_UP_Imp_Count[9] == 1);

		forever
		begin
			#10.173	// 49.150 MHz
			DEV1_UP_PLL512x		= !DEV1_UP_PLL512x;
		end

	end
              
    //------------------------------------------------------------------------------------

	Counter_Variable_Width	#(10)
	DEV2_UP_Imp_Counter
	(
		.sres								(1'b 0),
		.ld_en								(1'b 0),
		.D									(10'h 000),
	    .cnt_en								(1'b 1),
		.Up_H_Down_L						(1'b 1),		
		.clk								(DEV2_RR_UP_Imp512xClk),
	    
		.Q									(DEV2_UP_Imp_Count[9:0])
	);

	initial 
	begin

		DEV2_UP_PLL512x_DEV0_HOC			= 1'b 0;

		wait					(DEV2_UP_Imp_Count[9] == 1);

		forever
		begin
			#10.173	// 49.150 MHz
			DEV2_UP_PLL512x_DEV0_HOC		= !DEV2_UP_PLL512x_DEV0_HOC;
		end

	end
              
	initial 
	begin

		DEV2_UP_PLL512x_DEV1_HOC			= 1'b 0;

		wait					(DEV2_UP_Imp_Count[9] == 1);

		forever
		begin
			#10.168	// 49.174 MHz
			DEV2_UP_PLL512x_DEV1_HOC		= !DEV2_UP_PLL512x_DEV1_HOC;
		end

	end
              
    //------------------------------------------------------------------------------------

	Counter_Variable_Width	#(10)
	DEV3_UP_Imp_Counter
	(
		.sres								(1'b 0),
		.ld_en								(1'b 0),
		.D									(10'h 000),
	    .cnt_en								(1'b 1),
		.Up_H_Down_L						(1'b 1),		
		.clk								(DEV3_RR_UP_Imp512xClk),
	    
		.Q									(DEV3_UP_Imp_Count[9:0])
	);

	initial 
	begin

		DEV3_UP_PLL512x_DEV0_HOC			= 1'b 0;

		wait					(DEV3_UP_Imp_Count[9] == 1);

		forever
		begin
			#10.173	// 49.150 MHz
			DEV3_UP_PLL512x_DEV0_HOC		= !DEV3_UP_PLL512x_DEV0_HOC;
		end

	end

	initial 
	begin

		DEV3_UP_PLL512x_DEV1_HOC			= 1'b 0;

		wait					(DEV3_UP_Imp_Count[9] == 1);

		forever
		begin
			#10.168	// 49.174 MHz
			DEV3_UP_PLL512x_DEV1_HOC		= !DEV3_UP_PLL512x_DEV1_HOC;
		end

	end

    //------------------------------------------------------------------------------------

	initial 
	begin
		HotPlug_Test_En			= 1'b 1;
//		DEV1_Gate_H_DEV3_Gate_L	= 1'b 1;	// One means disconnect and reconnect the HOC, zero means disconnect and reconnect the EOC.
		DEV2_Gate				= 1'b 1;	// Connection status of cable between DEV1 & DEV2. 

	end
              
    //------------------------------------------------------------------------------------
	// This signal attaches and detaches DEV0 from the head of the daisy-chain:

	initial 
	begin

		DEV1_Gate				= 1'b 1;

		#150000
		DEV1_Gate				= 1'b 0;

		#150000
		DEV1_Gate				= 1'b 1;

		#450000
		DEV1_Gate				= 0;

		#150000
		DEV1_Gate				= 1'b 1;

		#450000
		DEV1_Gate				= 1'b 0;

		#150000
		DEV1_Gate				= 1'b 1;

		#450000
		DEV1_Gate				= 1'b 0;

		#150000
		DEV1_Gate				= 1'b 1;

		#450000
		DEV1_Gate				= 1'b 0;

		#150000
		DEV1_Gate				= 1'b 1;

	end
              
    //------------------------------------------------------------------------------------
	// This signal attaches and detaches DEV3 from the end of the daisy-chain:

	initial 
	begin

		DEV3_Gate				= 1'b 1;

		#450000
		DEV3_Gate				= 1'b 0;

		#150000
		DEV3_Gate				= 1'b 1;

		#450000
		DEV3_Gate				= 1'b 0;

		#150000
		DEV3_Gate				= 1'b 1;

		#450000
		DEV3_Gate				= 1'b 0;

		#150000
		DEV3_Gate				= 1'b 1;

		#450000
		DEV3_Gate				= 1'b 0;

		#150000
		DEV3_Gate				= 1'b 1;

		#450000
		DEV3_Gate				= 1'b 0;

		#150000
		DEV3_Gate				= 1'b 1;

	end
              
    //==================================================================================================
    // Post-Operation Checks:
    // (none)
    
    //==================================================================================================

endmodule





