module CommonModule_16Daisy_Control_SubSystem 
(
	A_MPU0_SPI1_MOSI,
	A_MPU0_SPI1_CLK,
	X_512xClk,

	X_MPU0_SPI2_MOSI,
	X_MPU0_SPI2_CLK
);    

	input   		A_MPU0_SPI1_MOSI;                                          
	input   		A_MPU0_SPI1_CLK;                                          
	input           X_512xClk;                                        

	output			X_MPU0_SPI2_MOSI;
	output			X_MPU0_SPI2_CLK;

    //==================================================================================================
    // Include Files:

//	`include        "c:/Saves/MultiApp_Projects/Amelias_Compass/ControllerHub8/Verilog/ControllerHub8_Verilog_Rev_1_4/Source/ControllerHub8_Includes.v"

    //==================================================================================================

    // Template:
    //------------------------------------------------------------------------------------
/*
	CommonModule_16Daisy_Control_SubSystem 
	CommonModule_16Daisy_Control_SubSystem 
	( 
		.A_MPU0_SPI1_MOSI					(A_MPU0_SPI1_MOSI),
		.A_MPU0_SPI1_CLK					(A_MPU0_SPI1_CLK),
		.X_512xClk							(X_512xClk),	
	
		.X_MPU0_SPI2_MOSI					(X_MPU0_SPI2_MOSI),
		.X_MPU0_SPI2_CLK					(X_MPU0_SPI2_CLK)
	);
*/
    //==================================================================================================
    // Register Declarations:
    
    // Flip-flops, i.e., outputs of synchronous blocks:
    // (none)

    // Outputs of combinatorial blocks:
    // (none)
        
    //===================================================================================================
    // Wire Declarations:
    
    // Outputs of instantiated modules:

    // CommonModule_16Daisy_Control_Port:
    wire            X_CP_Read_Access;              
    wire   	[5:0]	X_CP_Address; 
    wire   	[7:0]	X_CP_Write_Data;           
	wire            X_CP_Command_Waiting_latch;
	wire			X_retimed_CP_StrobeEnd_pulse;
	wire			X_CP_AddrTrig_flag;

    // MixDock_CP_TestReg_Module:
	wire			X_CpuBusyReg_Data;
	wire			X_CpuBusyReg_Ack_pulse;
	wire	[7:0]	X_UsbInMidiOut_Data;
	wire			X_UsbInMidiOut_Ack_pulse;
	wire			X_New_UsbInMidiOut_Ready_pulse;
	wire	[7:0]	X_TestRegister_Data;
	wire			X_TestReg_Ack_pulse;

    // MixDock_CP_ReadReg_Module:
	wire			X_MPU0_SPI2_MOSI;
	wire			X_MPU0_SPI2_CLK;
	wire			X_Individual_ID_Read_Ack_pulse;
	wire			X_Word_Selected_is_MIDI_ShiftReg_d;									

    // Declarations for combinatorial assignments:

	wire			A_OR_of_ACK_3pulses_to_CP_d;

	wire			X_USB_Gimme_Next_Byte_pulse_d;

    //===================================================================================================
    // Wire Assignments:

	assign			A_OR_of_ACK_3pulses_to_CP_d		
											=	(
													X_CpuBusyReg_Ack_pulse
													|
													X_Individual_ID_Read_Ack_pulse
													|
													X_UsbInMidiOut_Ack_pulse		// Don't need 3puls
													|
													X_TestReg_Ack_pulse
												);

	assign			X_USB_Gimme_Next_Byte_pulse_d		
											=	(
													X_CP_Read_Access
													&
													X_retimed_CP_StrobeEnd_pulse		
													&
													!X_CP_AddrTrig_flag
													&
													X_Word_Selected_is_MIDI_ShiftReg_d			
												);

    //==================================================================================================
    // Component Instantiations:
    
	CommonModule_16Daisy_Control_Port 
	CommonModule_16Daisy_Control_Port 
	(
		.A_MPU0_SPI1_MOSI					(A_MPU0_SPI1_MOSI), 
		. A_MPU0_SPI1_CLK					(A_MPU0_SPI1_CLK), 
		.A_OR_of_ACK_3pulses_to_CP_d		(A_OR_of_ACK_3pulses_to_CP_d),
		.X_512xClk             				(X_512xClk),
	
		.X_CP_Read_Access          			(X_CP_Read_Access),         
		.X_CP_Address        				(X_CP_Address[5:0]),      
		.X_CP_Write_Data          			(X_CP_Write_Data[7:0]),      
		.X_CP_Command_Waiting_latch     	(X_CP_Command_Waiting_latch), 
		.X_retimed_CP_StrobeEnd_pulse		(X_retimed_CP_StrobeEnd_pulse),	
		.X_CP_AddrTrig_flag					(X_CP_AddrTrig_flag)	
	);

    //------------------------------------------------------------------------------------

    CommonModule_16Daisy_CP_WriteReg_Module	
    CommonModule_16Daisy_CP_WriteReg_Module	
    ( 
        .X_CP_Read_Access           		(X_CP_Read_Access),         
        .X_CP_Address        				(X_CP_Address[5:0]),      
        .X_CP_Write_Data          			(X_CP_Write_Data[7:0]),      
        .X_CP_Command_Waiting_latch     	(X_CP_Command_Waiting_latch), 
		.X_512xClk             				(X_512xClk),
        
        .X_CpuBusyReg_Data            		(X_CpuBusyReg_Data),	
        .X_CpuBusyReg_Ack_pulse      		(X_CpuBusyReg_Ack_pulse),
        .X_UsbInMidiOut_Data            	(X_UsbInMidiOut_Data[7:0]),	
        .X_UsbInMidiOut_Ack_pulse      		(X_UsbInMidiOut_Ack_pulse),
        .X_New_UsbInMidiOut_Ready_pulse		(X_New_UsbInMidiOut_Ready_pulse),
        .X_TestRegister_Data            	(X_TestRegister_Data[7:0]),	
        .X_TestReg_Ack_pulse      			(X_TestReg_Ack_pulse)
    );

    //------------------------------------------------------------------------------------

	CommonModule_16Daisy_CP_ReadReg_Module	
	CommonModule_16Daisy_CP_ReadReg_Module	
	( 
		.X_CP_Read_Access           		(X_CP_Read_Access),         
		.X_CP_Address						(X_CP_Address[5:0]),      
		.X_CP_Command_Waiting_latch     	(X_CP_Command_Waiting_latch), 
		.X_TestRegister_Data            	(X_TestRegister_Data[7:0]),	
		.X_USB_Tx_Byte_Data					(8'h 00),	
		.X_Individual_ID_Byte				(7'h 00),
		.X_512xClk             				(X_512xClk),
	
		.X_MPU0_SPI2_MOSI					(X_MPU0_SPI2_MOSI),	
		.X_MPU0_SPI2_CLK					(X_MPU0_SPI2_CLK),	
		.X_Individual_ID_Read_Ack_pulse		(X_Individual_ID_Read_Ack_pulse),
		.X_Word_Selected_is_MIDI_ShiftReg_d	(X_Word_Selected_is_MIDI_ShiftReg_d)
	);

    //==================================================================================================
    // Combinatorial Blocks:
    // (none)

    //==================================================================================================
    // Synchronous Blocks:
    // (none)
        
    //==================================================================================================

endmodule


