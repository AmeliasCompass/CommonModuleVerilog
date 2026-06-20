//======================================================================================================

module CommonModule_16Daisy_CP_WriteReg_Module 
(
    X_CP_Read_Access,            
    X_CP_Address,         
    X_CP_Write_Data,           
    X_CP_Command_Waiting_latch,      
    X_512x96k_1024x48k_Clk,            

	X_CpuBusyReg_Data,    
    X_CpuBusyReg_Ack_pulse,
	X_UsbInMidiOut_Data,    
    X_UsbInMidiOut_Ack_pulse,
    X_New_UsbInMidiOut_Ready_pulse,
	X_TestRegister_Data,    
    X_TestReg_Ack_pulse
);    

    input   		X_CP_Read_Access;      
    input   [5:0]	X_CP_Address;   
    input   [7:0]	X_CP_Write_Data;     
	input			X_CP_Command_Waiting_latch;
    input          	X_512x96k_1024x48k_Clk; 
         
	output			X_CpuBusyReg_Data;
	output			X_CpuBusyReg_Ack_pulse;  
	output	[7:0]	X_UsbInMidiOut_Data;
	output			X_UsbInMidiOut_Ack_pulse;  
	output			X_New_UsbInMidiOut_Ready_pulse;  
	output	[7:0]	X_TestRegister_Data;
	output			X_TestReg_Ack_pulse;  

	// Template:
    //------------------------------------------------------------------------------------

//	CommonModule_16Daisy_CP_WriteReg_Module	
//	CommonModule_16Daisy_CP_WriteReg_Module	
//	( 
//		.X_CP_Read_Access           		(X_CP_Read_Access),         
//		.X_CP_Address        				(X_CP_Address[5:0]),      
//		.X_CP_Write_Data          			(X_CP_Write_Data[7:0]),      
//		.X_CP_Command_Waiting_latch     	(X_CP_Command_Waiting_latch), 
//		.X_512x96k_1024x48k_Clk             (X_512x96k_1024x48k_Clk),
//	
//		.X_CpuBusyReg_Data            		(X_CpuBusyReg_Data),	
//		.X_CpuBusyReg_Ack_pulse      		(X_CpuBusyReg_Ack_pulse),
//		.X_UsbInMidiOut_Data            	(X_UsbInMidiOut_Data[7:0]),	
//		.X_UsbInMidiOut_Ack_pulse      		(X_UsbInMidiOut_Ack_pulse),
//		.X_New_UsbInMidiOut_Ready_pulse     (X_New_UsbInMidiOut_Ready_pulse),
//		.X_TestRegister_Data            	(X_TestRegister_Data[7:0]),	
//		.X_TestReg_Ack_pulse      			(X_TestReg_Ack_pulse)
//	);
    
    //==================================================================================================

//	`include        "CommonModule_16Daisy_Includes.v"		// TODO: create this file

    //==================================================================================================
    // Register Declarations:
    
    // Flip-flops, i.e., outputs of synchronous blocks:
    // (none)

    // Outputs of combinatorial blocks:
    // (none)
            
    //==================================================================================================
    // Wire Declarations:
    
    // Outputs of instantiated modules:

	wire			X_CpuBusyReg_Wr_En_pulse;
//	wire			X_CpuBusyReg_Rd_En_pulse;
	wire			X_MIDI_Wr_En_pulse;
//	wire			X_MIDI_Rd_En_pulse;
	wire			X_TestReg_Wr_En_pulse;
	wire			X_TestReg_Rd_En_pulse;

	wire			X_CpuBusyReg_Data;
	wire			X_CpuBusyReg_Ack_pulse;
//	wire			X_New_CpuBusyReg_Ready_pulse;

	wire	[7:0]	X_UsbInMidiOut_Data;
	wire			X_UsbInMidiOut_Ack_pulse;
	wire			X_New_UsbInMidiOut_Ready_pulse;

	wire	[7:0]	X_TestRegister_Data;
	wire			X_TestReg_Ack_pulse;
	wire			X_New_TestReg_Ready_pulse;

	wire			X_TestReg_PingDat;									// Test
	wire			X_TestReg_PingVal;									// Testg

    // Declarations for combinatorial assignments:

	wire			X_Word_Selected_is_CpuBusyReg_d;
	wire			X_Word_Selected_is_MIDI_ShiftReg_d;
//	wire			X_Word_Selected_is_Individual_ID_Reg_d;
	wire			X_Word_Selected_is_TestReg_d;

    wire            X_CpuBusyReg_Wr_En_d;
//	wire            X_CpuBusyReg_Rd_En_d;

    wire            X_MIDI_Wr_En_d;
//	wire            X_MIDI_Rd_En_d;

    wire            X_TestReg_Wr_En_d;
    wire            X_TestReg_Rd_En_d;

    //==================================================================================================
    // Wire Assignments:

	assign			X_Word_Selected_is_CpuBusyReg_d	
											=   (
													X_CP_Address[5:0] 
													== 
													`COMMONMODULE_CPU_BUSY_WORDADDR
        										);

	assign			X_Word_Selected_is_MIDI_ShiftReg_d	
											=   (
													X_CP_Address[5:0] 
													== 
													`COMMONMODULE_SHIFTREG_WORDADDR
        										);

//	assign			X_Word_Selected_is_Individual_ID_Reg_d	
//											=   (
//													X_CP_Address[5:0] 
//													== 
//													`COMMONMODULE_USB_DEVICE_ID_WORDADDR
//        										);

	assign			X_Word_Selected_is_TestReg_d	
											=   (
													X_CP_Address[5:0] 
													== 
													`COMMONMODULE_TESTREG_WORDADDR
        										);

    //------------------------------------------------------------------------------------

	assign			X_CpuBusyReg_Wr_En_d	=   (
													X_CP_Command_Waiting_latch
													&
													X_Word_Selected_is_CpuBusyReg_d
													&
	        										!X_CP_Read_Access
        										);

//	assign			X_CpuBusyReg_Rd_En_d	=   (
//													X_CP_Command_Waiting_latch
//													&
//													X_Word_Selected_is_CpuBusyReg_d
//													&
//	        										X_CP_Read_Access
//        										);

    //------------------------------------------------------------------------------------

	assign			X_MIDI_Wr_En_d			=   (
													X_CP_Command_Waiting_latch
													&
													X_Word_Selected_is_MIDI_ShiftReg_d
													&
	        										!X_CP_Read_Access
        										);

//	assign			X_MIDI_Rd_En_d			=   (
//													X_CP_Command_Waiting_latch
//													&
//													X_Word_Selected_is_MIDI_ShiftReg_d
//													&
//	        										X_CP_Read_Access
//        										);

    //------------------------------------------------------------------------------------

	assign			X_TestReg_Wr_En_d		=   (
													X_CP_Command_Waiting_latch
													&
													X_Word_Selected_is_TestReg_d
													&
	        										!X_CP_Read_Access
        										);

	assign			X_TestReg_Rd_En_d		=   (
													X_CP_Command_Waiting_latch
													&
													X_Word_Selected_is_TestReg_d
													&
	        										X_CP_Read_Access
        										);

    //==================================================================================================
    // Component Instantiations:
    
	LeadEdge_Variable_Width #(4)
	Front_End_Leadedger
	(
		.sres								(1'b 0),
        .ld_en              				(1'b 1),
				
		.Level_In							(
												{
													X_CpuBusyReg_Wr_En_d,
//													X_CpuBusyReg_Rd_En_d,
													X_MIDI_Wr_En_d,
//													X_MIDI_Rd_En_d,
													X_TestReg_Wr_En_d,
													X_TestReg_Rd_En_d
												}
											),

		.clk								(X_512x96k_1024x48k_Clk),
	    
		.Pulse_Out_d						(
												{
													X_CpuBusyReg_Wr_En_pulse,
//													X_CpuBusyReg_Rd_En_pulse,
													X_MIDI_Wr_En_pulse,
//													X_MIDI_Rd_En_pulse,
													X_TestReg_Wr_En_pulse,
													X_TestReg_Rd_En_pulse
												}
											)
	);

    //------------------------------------------------------------------------------------

    Register_Variable_Width #(1)
    X_CpuBusy_Data_Reg
    (
		.sres								(1'b 0),
        .ld_en              				(X_CpuBusyReg_Wr_En_pulse),
        .D                  				(X_CP_Write_Data[0]),
        .clk             					(X_512x96k_1024x48k_Clk),

        .Q   								(X_CpuBusyReg_Data)
    );

    //------------------------------------------------------------------------------------

    SRFF
    X_CpuBusyReg_Ack_pulse_FF
    (
        .Swin_H_Rwin_L              		(1'b 1),	// swin

        .S              					(
        										X_CpuBusyReg_Wr_En_pulse
//												|
//												X_CpuBusyReg_Rd_En_pulse
        									),
											
        .R                  				(X_CpuBusyReg_Ack_pulse),
        .clk             					(X_512x96k_1024x48k_Clk),

        .Q   								(X_CpuBusyReg_Ack_pulse)
    );

    //------------------------------------------------------------------------------------
/*
    Register_Variable_Width #(1)
    X_New_CpuBusyReg_Ready_pulse_FF
    (
		.sres								(1'b 0),
        .ld_en              				(1'b 1),
        .D                  				(X_CpuBusyReg_Wr_En_pulse),
        .clk             					(X_512x96k_1024x48k_Clk),

        .Q   								(X_New_CpuBusyReg_Ready_pulse)
    );
*/
    //------------------------------------------------------------------------------------

    Register_Variable_Width #(8)
    X_UsbInMidiOut_Data_reg
    (
		.sres								(1'b 0),
        .ld_en              				(X_MIDI_Wr_En_pulse),
        .D                  				(X_CP_Write_Data[7:0]),
        .clk             					(X_512x96k_1024x48k_Clk),

        .Q   								(X_UsbInMidiOut_Data[7:0])
    );

    //------------------------------------------------------------------------------------

    SRFF
    X_UsbInMidiOut_Ack_pulse_FF
    (
        .Swin_H_Rwin_L              		(1'b 1),	// swin

        .S              					(X_MIDI_Wr_En_pulse),
											
        .R                  				(X_UsbInMidiOut_Ack_pulse),
        .clk             					(X_512x96k_1024x48k_Clk),

        .Q   								(X_UsbInMidiOut_Ack_pulse)
    );

    //------------------------------------------------------------------------------------

    Register_Variable_Width #(1)
    X_New_UsbInMidiOut_Ready_pulse_FF
    (
		.sres								(1'b 0),
        .ld_en              				(1'b 1),
        .D                  				(X_MIDI_Wr_En_pulse),
        .clk             					(X_512x96k_1024x48k_Clk),

        .Q   								(X_New_UsbInMidiOut_Ready_pulse)
    );

    //------------------------------------------------------------------------------------

    Register_Variable_Width #(8)
    X_Test_Data_Reg
    (
		.sres								(1'b 0),
        .ld_en              				(X_TestReg_Wr_En_pulse),
        .D                  				(X_CP_Write_Data[7:0]),
        .clk             					(X_512x96k_1024x48k_Clk),

        .Q   								(X_TestRegister_Data[7:0])
    );

    //------------------------------------------------------------------------------------

    SRFF
    X_TestReg_Ack_pulse_FF
    (
        .Swin_H_Rwin_L              		(1'b 1),	// swin

        .S              					(
        										X_TestReg_Wr_En_pulse
												|
												X_TestReg_Rd_En_pulse
        									),
											
        .R                  				(X_TestReg_Ack_pulse),
        .clk             					(X_512x96k_1024x48k_Clk),

        .Q   								(X_TestReg_Ack_pulse)
    );

    //------------------------------------------------------------------------------------

    Register_Variable_Width #(1)
    X_New_TestReg_Ready_pulse_FF
    (
		.sres								(1'b 0),
        .ld_en              				(1'b 1),
        .D                  				(X_TestReg_Wr_En_pulse),
        .clk             					(X_512x96k_1024x48k_Clk),

        .Q   								(X_New_TestReg_Ready_pulse)
    );

    //------------------------------------------------------------------------------------

	Pinger_Variable_Width	#(8, 3)	// First parameter is "n", 2nd is number of bits
	X_TestReg_PingDat_reg					// express "n".
	(
	    .Ping_Trigger_d						(X_New_TestReg_Ready_pulse),
	    .shift_out_en						(1'b 1),
	    .Input_Bus							(X_TestRegister_Data[7:0]),
	    .clk								(X_512x96k_1024x48k_Clk),
	    
	    .Pinger_SerDat						(X_TestReg_PingDat),
	    .Pings_Valid						(X_TestReg_PingVal)
	);
    
    //==================================================================================================
    // Combinatorial Blocks:
    // (none)

    //==================================================================================================
    // Synchronous Blocks:
    // (none)
        
    //==================================================================================================

endmodule


