//====================================================================================================

`timescale  1 ns  /  1 ps

module   CommonModule_16Daisy_Control_Port_TestBench
(
);

    //==================================================================================================
    // Task File Includes:
    
//	`include        "Task_File.v"

    //==================================================================================================
    // Register Declarations:
    
    // Flip-Flops in synchronous blocks:
    // (None)
    
    // Outputs of combinatorial blocks:
    // (None)
    
    // Outputs of waveform generators (i.e., "Initial" blocks):

	reg				A_MPU0_SPI1_MOSI;
	reg				A_MPU0_SPI1_CLK;
	reg				A_OR_of_ACK_3pulses_to_CP_d;
	reg				X_PowerUp_Init_pulse_d;
	reg				X_512xClk;

    //==================================================================================================
    // Wire Declarations:
    
    // Outputs of instantiated modules:

	wire			X_CP_Read_Access;
	wire	[14:0]	X_CP_Address;
	wire	[15:0]	X_CP_Write_Data;
	wire			X_CP_Command_Waiting_latch;
	wire			X_retimed_CP_StrobeEnd_pulse;
	wire			X_CP_AddrTrig_flag;
	wire			X_CP_PingDat;
	wire			X_CP_PingVal;

    // Declarations for combinatorial assignments:
    // (None)

    //==================================================================================================
    // Wire Assignments:
    // (None)

    //==================================================================================================
    // Component Instantiations:

	//------------------------------------------------------------------------------------

	CommonModule_16Daisy_Control_Port
	CommonModule_16Daisy_Control_Port
	(
		.A_MPU0_SPI1_MOSI					(A_MPU0_SPI1_MOSI),
		.A_MPU0_SPI1_CLK					(A_MPU0_SPI1_CLK),
		.A_OR_of_ACK_3pulses_to_CP_d		(A_OR_of_ACK_3pulses_to_CP_d),
		.X_PowerUp_Init_pulse_d				(X_PowerUp_Init_pulse_d),
		.X_512xClk							(X_512xClk),

		.X_CP_Read_Access					(X_CP_Read_Access),
		.X_CP_Address						(X_CP_Address),
		.X_CP_Write_Data					(X_CP_Write_Data),
		.X_CP_Command_Waiting_latch			(X_CP_Command_Waiting_latch),
		.X_retimed_CP_StrobeEnd_pulse		(X_retimed_CP_StrobeEnd_pulse),
		.X_CP_AddrTrig_flag					(X_CP_AddrTrig_flag)
//		.X_CP_PingDat						(X_CP_PingDat),
//		.X_CP_PingVal						(X_CP_PingVal)
	);    
	assign			X_CP_PingVal			=	0;
	assign			X_CP_PingDat			=	0;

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

		A_MPU0_SPI1_CLK					= 1'b 0;

		#200;
		forever
		begin
			#???                                                         // ??? MHz
			A_MPU0_SPI1_CLK				= !A_MPU0_SPI1_CLK;
		end

	end

	//------------------------------------------------------------------------------------

	initial 
	begin

		X_512xClk						= 1'b 0;

		#200;
		forever
		begin
			#???                                                         // ??? MHz
			X_512xClk					= !X_512xClk;
		end

	end

	//------------------------------------------------------------------------------------

	initial 
	begin

		A_MPU0_SPI1_MOSI				= 1'b 0;
		A_OR_of_ACK_3pulses_to_CP_d		= 1'b 0;
		X_PowerUp_Init_pulse_d			= 1'b 0;

		// TODO: Add stimulus

	end

	//------------------------------------------------------------------------------------

    //==================================================================================================
    // Post-Operation Checks:
    // (none)
    
    //==================================================================================================

endmodule



