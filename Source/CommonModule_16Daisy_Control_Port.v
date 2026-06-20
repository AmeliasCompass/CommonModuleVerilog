//======================================================================================================
//
//  SPI1 Control Port  (STM32 -> FPGA, unidirectional)
//
//  Frame layout, 32 bits, MSB first:
//
//      Bit 31      : R/W  (1 = read request, 0 = write)
//      Bits 30:24  : Group_ID[6:0]
//      Bits 23:16  : Param_ID[7:0]
//      Bits 15:8   : Data_Hi[7:0]
//      Bits 7:0    : Data_Lo[7:0]
//
//  Arrival of the 32nd bit fires the command (sets X_CP_Command_Waiting_latch).
//  On a read, the data bytes are ignored; the WriteReg module ignores reads,
//  and the ReadReg module loads the addressed value into the SPI2 Tx path.
//
//  Compared with the original parallel-bus Control Port:
//      Removed:    MPU_Data_L_AddrTrig_H, MPU_BiDir_Data[7:0], MPU_Strobe
//      Added:      A_MPU0_SPI1_MOSI, A_MPU0_SPI1_CLK
//      Widened:    X_CP_Address  5:0  ->  14:0  ({Group_ID[6:0], Param_ID[7:0]})
//                  X_CP_Write_Data 7:0  ->  15:0  ({Data_Hi[7:0], Data_Lo[7:0]})
//      Unchanged:  A_OR_of_ACK_3pulses_to_CP_d, X_CP_Read_Access,
//                  X_CP_Command_Waiting_latch,
//                  X_CP_AddrTrig_flag
//
//======================================================================================================

// To-Do

// The SPI1 bus from the STM32 processor comes straight into this module.  A message consists of a series of byte-long
// serial packets.  The byte packets are separated by some minimum amount of time, so they're easy to differentiate 
// when looking at them on the oscilloscope.  I'm not sure what mechanism in the STM32 separates the individual bytes
// with a little pause in between, but I'll take it!  So we have an opportunity to notice these pauses betweeen bytes,
// and reset the bit-counter.  We also then ought to notice the much longer pause between whole messages, ane reset
// the byte counter.  Otherwise we're running open loop.  If the cable gets yanked mid-message, we're not necessarily
// going to recover automatically.

// So next time I look at the SPI traffic on the oscilloscope, I need to measure the between-bytes pause, and if
// possible see what the smallest space between whole messages might be.

// And actually, just implement a single time-out that fires after a period of no activity that is longer than the space
// between bytes.  Don't be too aggressive, this will be redundant the vast majority of time, firing after all normal
// messages that have already left things in a reset state.  This is just a watchdog timer to avoid hanging the machine.
// As a first approximation, maybe just set an 8-bit down-counter to maxcount every time a SPI clock comes in.  Reset the 
// machine when it hits one, just before going to zero again.

// Another thought I had is that perhaps we could build in an external reset, like fire a long burst of alternating data.

//======================================================================================================

module CommonModule_16Daisy_Control_Port
(
	A_MPU0_SPI1_MOSI,
	A_MPU0_SPI1_CLK,
	A_OR_of_ACK_3pulses_to_CP_d,
	X_PowerUp_Init_pulse_d,
	X_512xClk,

	X_CP_Read_Access,
	X_CP_Address,
	X_CP_Write_Data,
	X_CP_Command_Waiting_latch,
	X_retimed_CP_StrobeEnd_pulse,
	X_CP_AddrTrig_flag
);

	input			A_MPU0_SPI1_MOSI;
	input			A_MPU0_SPI1_CLK;
	input			A_OR_of_ACK_3pulses_to_CP_d;
	input			X_PowerUp_Init_pulse_d;
	input			X_512xClk;

	output			X_CP_Read_Access;
	output	[14:0]	X_CP_Address;								// {Group_ID[6:0], Param_ID[7:0]}
	output	[15:0]	X_CP_Write_Data;							// {Data_Hi[7:0], Data_Lo[7:0]}
	output			X_CP_Command_Waiting_latch;
	output			X_retimed_CP_StrobeEnd_pulse;
	output			X_CP_AddrTrig_flag;

//	Template:
	//------------------------------------------------------------------------------------
/*
	CommonModule_16Daisy_Control_Port
	CommonModule_16Daisy_Control_Port
	(
		.A_MPU0_SPI1_MOSI				(A_MPU0_SPI1_MOSI),
		.A_MPU0_SPI1_CLK				(A_MPU0_SPI1_CLK),
		.A_OR_of_ACK_3pulses_to_CP_d	(A_OR_of_ACK_3pulses_to_CP_d),
		.X_PowerUp_Init_pulse_d			(X_PowerUp_Init_pulse_d),
		.X_512xClk						(X_512xClk),

		.X_CP_Read_Access				(X_CP_Read_Access),
		.X_CP_Address					(X_CP_Address[14:0]),
		.X_CP_Write_Data				(X_CP_Write_Data[15:0]),
		.X_CP_Command_Waiting_latch		(X_CP_Command_Waiting_latch),
		.X_retimed_CP_StrobeEnd_pulse	(X_retimed_CP_StrobeEnd_pulse),
		.X_CP_AddrTrig_flag				(X_CP_AddrTrig_flag)
	);
*/

    //==================================================================================================
    // Include Files:

//	`include		"CommonModule_16Daisy_Includes.v"				// TODO: create

    //==================================================================================================
    // Register Declarations:

    // Flip-flops, i.e., outputs of synchronous blocks:
    // (none)

    // Outputs of combinatorial blocks:
    // (none)

    //===================================================================================================
    // Wire Declarations:

    // Outputs of instantiated modules:

	wire			X_retimed_SPI1_CLK_pulse;						// one pulse per SPI1 CLK leading edge
	wire			X_retimed_SPI1_CLK_End_pulse;					// one pulse per SPI1 CLK trailing edge
	wire			X_retimed_OR_of_ACKs_pulse;

	wire	[31:0]	X_SPI1_Frame;									// accumulates all 32 bits of incoming frame
	wire	[4:0]	X_SPI1_BitCount;								// 0 -> 31, wraps; frame complete when count = 31

	wire			X_CP_Read_Access;
	wire	[14:0]	X_CP_Address;
	wire	[15:0]	X_CP_Write_Data;
	wire			X_CP_Command_Waiting_latch;
	wire			X_retimed_CP_StrobeEnd_pulse;

	wire			X_CP_PingDat;									// Test
	wire			X_CP_PingVal;									// Test

    // Declarations for combinatorial assignments:

	wire			X_SPI1_Frame_Complete_d;
	wire			X_CP_AddrTrig_flag;
	wire			X_CP_Watchdog_Exp_pulse_d;

    //===================================================================================================
    // Wire Assignments:

	assign			X_SPI1_Frame_Complete_d
												=	(
														X_retimed_SPI1_CLK_pulse
														&
														(X_SPI1_BitCount[4:0] == 5'h 1F)
													);

	assign			X_CP_AddrTrig_flag			=	X_SPI1_Frame_Complete_d;

	assign			X_CP_Watchdog_Exp_pulse_d	=	(X_Watchdog_Count[7:0]) == 8'h 01;

    //==================================================================================================
    // Component Instantiations:

	// Retime both edges of SPI1 CLK, and the register-module ACK, to the main clock domain.

	Retime_LeadEdge_Variable_Width	#(3)
	X_retimed_SPI1_CLK_FF
	(
		.Async_In						(
											{
												A_MPU0_SPI1_CLK,
												!A_MPU0_SPI1_CLK,
												A_OR_of_ACK_3pulses_to_CP_d
											}
										),

		.clk							(X_512xClk),

		.Sync_Pulse_Out_d				(
											{
												X_retimed_SPI1_CLK_pulse,
												X_retimed_SPI1_CLK_End_pulse,
												X_retimed_OR_of_ACKs_pulse
											}
										)
	);

    //------------------------------------------------------------------------------------
	// Count bit position within each SPI1 frame.  Counts 0 to 31, then wraps.
	// Frame complete fires when count = 31 (the 32nd and final bit is arriving).

	Counter_Variable_Width	#(5)
	X_SPI1_BitCount_ctr
	(
		.sres							(X_PowerUp_Init_pulse_d),
		.ld_en							(1'b 0),
		.D								(5'h 00),
		.cnt_en							(X_retimed_SPI1_CLK_pulse),
		.Up_H_Down_L					(1'b 1),
		.clk							(X_512xClk),

		.Q								(X_SPI1_BitCount[4:0])
	);

    //------------------------------------------------------------------------------------
	// Shift all 32 bits of the SPI1 frame in, MSB first.
	// After 32 SPI1 CLK edges: Q[31] = R/W, Q[30:24] = Group_ID, Q[23:16] = Param_ID,
	//                          Q[15:8] = Data_Hi, Q[7:0] = Data_Lo.

	ShiftReg_Variable_Length	#(32)
	X_SPI1_Frame_reg
	(
		.sres							(1'b 0),
		.ld_en							(X_retimed_SPI1_CLK_pulse),
		.D								(32'h 0000_0000),
		.shift_en						(1'b 1),
		.MSB_Out_First					(1'b 1),
		.Ser_In							(A_MPU0_SPI1_MOSI),
		.clk							(X_512xClk),

		.Q								(X_SPI1_Frame[31:0]),
		.MSB_Out						(),
		.LSB_Out						()
	);

    //------------------------------------------------------------------------------------
	// On frame complete, capture { R/W, Group_ID[6:0], Param_ID[7:0] } into the address register.
	// Q[15] -> X_CP_Read_Access, Q[14:0] -> X_CP_Address[14:0].

	Register_Variable_Width	#(16)
	Captured_AddrRW_reg
	(
		.sres							(1'b 0),
		.ld_en							(X_SPI1_Frame_Complete_d),
		.D								(X_SPI1_Frame[31:16]),
		.clk							(X_512xClk),

		.Q								(
											{
												X_CP_Read_Access,
												X_CP_Address[14:0]
											}
										)
	);

    //------------------------------------------------------------------------------------
	// On frame complete, capture { Data_Hi[7:0], Data_Lo[7:0] } into the write-data register.
	// Captured regardless of R/W; the WriteReg module ignores data bytes on read commands.

	Register_Variable_Width	#(16)
	Captured_WriteData_reg
	(
		.sres							(1'b 0),
		.ld_en							(X_SPI1_Frame_Complete_d),
		.D								(X_SPI1_Frame[15:0]),
		.clk							(X_512xClk),

		.Q								(X_CP_Write_Data[15:0])
	);

    //------------------------------------------------------------------------------------
	// X_retimed_CP_StrobeEnd_pulse: one main-clock cycle after frame complete.

	Register_Variable_Width	#(1)
	X_retimed_CP_StrobeEnd_pulse_FF
	(
		.sres							(1'b 0),
		.ld_en							(1'b 1),
		.D								(X_SPI1_Frame_Complete_d),
		.clk							(X_512xClk),

		.Q								(X_retimed_CP_StrobeEnd_pulse)
	);

    //------------------------------------------------------------------------------------
	// X_CP_Command_Waiting_latch: set when frame complete, cleared when register module acknowledges.

	SRFF
	X_CP_Command_Waiting_latch_FF
	(
		.Swin_H_Rwin_L					(1'b 0),	// rwin
		.S								(X_SPI1_Frame_Complete_d),
		.R								(X_retimed_OR_of_ACKs_pulse),
		.clk							(X_512xClk),

		.Q								(X_CP_Command_Waiting_latch)
	);

	//------------------------------------------------------------------------------------
	// Watchdog timer

	Counter_Variable_Width	#(8)
	X_Watchdog_Counter
	(
		.sres							(X_PowerUp_Init_pulse_d),
		.ld_en							(X_retimed_SPI1_CLK_pulse),
		.D								(8'h FF),
		.cnt_en							(1'b 1),
		.Up_H_Down_L					(1'b 0),
		.clk							(X_512xClk),

		.Q								(X_Watchdog_Count[7:0])
	);

   //------------------------------------------------------------------------------------

	Pinger_Variable_Width	#(8, 3)		// A "Pinger" allows a parallel bus to be observed serially for test
	X_CP_PingDat_reg
	(
		.Ping_Trigger_d					(X_SPI1_Frame_Complete_d),
		.shift_out_en					(1'b 1),
		.Input_Bus						(X_SPI1_Frame[7:0]),
		.clk							(X_512xClk),

		.Pinger_SerDat					(X_CP_PingDat),
		.Pings_Valid					(X_CP_PingVal)
	);

    //==================================================================================================
    // Combinatorial Blocks:
    // (none)

    //==================================================================================================
    // Synchronous Blocks:
    // (none)

    //==================================================================================================

endmodule
