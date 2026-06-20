//======================================================================================================

module CommonModule_16Daisy_CP_ReadReg_Module 
(
    X_CP_Read_Access,            
    X_CP_Address,         
    X_CP_Command_Waiting_latch,      
	X_TestRegister_Data,
	X_USB_Tx_Byte_Data,
	X_Individual_ID_Byte,
    X_512x96k_1024x48k_Clk,            

    MPU_Read_Data_d,
	X_Individual_ID_Read_Ack_pulse,
    X_Word_Selected_is_MIDI_ShiftReg_d														
);    

    input   		X_CP_Read_Access;      
    input   [5:0]	X_CP_Address;   
	input			X_CP_Command_Waiting_latch;
	input	[7:0]	X_TestRegister_Data;
	input	[7:0]	X_USB_Tx_Byte_Data;
	input	[6:0]	X_Individual_ID_Byte;
    input          	X_512x96k_1024x48k_Clk; 
         
    output	[7:0]	MPU_Read_Data_d;
	output			X_Individual_ID_Read_Ack_pulse;
    output			X_Word_Selected_is_MIDI_ShiftReg_d;									

	// Template:
    //------------------------------------------------------------------------------------
/*
	CommonModule_16Daisy_CP_ReadReg_Module	
	CommonModule_16Daisy_CP_ReadReg_Module	
	( 
		.X_CP_Read_Access           		(X_CP_Read_Access),         
		.X_CP_Address						(X_CP_Address[5:0]),      
		.X_CP_Command_Waiting_latch     	(X_CP_Command_Waiting_latch), 
		.X_TestRegister_Data            	(X_TestRegister_Data[7:0]),	
		.X_USB_Tx_Byte_Data					(X_USB_Tx_Byte_Data[7:0]),	
		.X_Individual_ID_Byte				(X_Individual_ID_Byte[6:0]),
		.X_512x96k_1024x48k_Clk             (X_512x96k_1024x48k_Clk),
	
		.MPU_Read_Data_d					(MPU_Read_Data_d[7:0]),	
		.X_Individual_ID_Read_Ack_pulse		(X_Individual_ID_Read_Ack_pulse),
		.X_Word_Selected_is_MIDI_ShiftReg_d	(X_Word_Selected_is_MIDI_ShiftReg_d)
	);
*/    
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

	wire			X_Individual_ID_Rd_En_pulse;
	wire			X_Individual_ID_Read_Ack_pulse;

	wire	[7:0]	X_Control_Port_Read_Reg;

    // Declarations for combinatorial assignments:

//	wire			X_Word_Selected_is_CpuBusyReg_d;
	wire			X_Word_Selected_is_MIDI_ShiftReg_d;
	wire			X_Word_Selected_is_Individual_ID_Reg_d;
	wire			X_Word_Selected_is_TestReg_d;

	wire	[7:0]	MPU_Read_Data_d;

	wire			X_Individual_ID_Reg_Rd_En_d;

    //==================================================================================================
    // Wire Assignments:

//	assign			X_Word_Selected_is_CpuBusyReg_d	
//											=   (
//													X_CP_Address[5:0] 
//													== 
//													`COMMONMODULE_CPU_BUSY_WORDADDR
//        										);

	assign			X_Word_Selected_is_MIDI_ShiftReg_d	
											=   (
													X_CP_Address[5:0] 
													== 
													`COMMONMODULE_SHIFTREG_WORDADDR
        										);

	assign			X_Word_Selected_is_Individual_ID_Reg_d	
											=   (
													X_CP_Address[5:0] 
													== 
													`COMMONMODULE_USB_DEVICE_ID_WORDADDR
        										);

	assign			X_Word_Selected_is_TestReg_d	
											=   (
													X_CP_Address[5:0] 
													== 
													`COMMONMODULE_TESTREG_WORDADDR
        										);

    //------------------------------------------------------------------------------------

	assign			MPU_Read_Data_d[7:0]	=	X_Control_Port_Read_Reg[7:0];

    //------------------------------------------------------------------------------------

	assign			X_Individual_ID_Reg_Rd_En_d		
											=   (
													X_CP_Command_Waiting_latch
													&
													X_Word_Selected_is_Individual_ID_Reg_d
													&
	        										X_CP_Read_Access
        										);

    //==================================================================================================
    // Component Instantiations:

	LeadEdge_Variable_Width	#(1)
	Front_End_Leadedger
	(
		.sres								(1'b 0),		
		.ld_en 								(1'b 1),		
		.Level_In							(X_Individual_ID_Reg_Rd_En_d),
		.clk								(X_512x96k_1024x48k_Clk),
	    
		.Pulse_Out_d						(X_Individual_ID_Rd_En_pulse)
	);

    //------------------------------------------------------------------------------------

	Register_Variable_Width	#(1)
	X_Individual_ID_Read_Ack_pulse_FF
	(
		.sres								(1'b 0),
		.ld_en								(1'b 1),
		.D									(X_Individual_ID_Rd_En_pulse),
		.clk								(X_512x96k_1024x48k_Clk),
	    
		.Q									(X_Individual_ID_Read_Ack_pulse)
	);

    //------------------------------------------------------------------------------------

	Register_Variable_Width	#(8)
    X_Control_Port_Read_Register   
    (
		.sres								(1'b 0),
		.ld_en								(1'b 1),

        .D                                  (
//												(
//													X_Word_Selected_is_CpuBusyReg_d
//													?
//													X_TestRegister_Data[7:0]
//													:
//													8'h 00
//												)
//												|
												(
													X_Word_Selected_is_MIDI_ShiftReg_d
													?
													X_USB_Tx_Byte_Data[7:0] 
													:
													8'h 00
												)
												|
												(
													X_Word_Selected_is_Individual_ID_Reg_d
													?
													{
														1'b 0,
														X_Individual_ID_Byte[6:0] 
													}
													:
													8'h 00
												)
												|
												(
													X_Word_Selected_is_TestReg_d
													?
													X_TestRegister_Data[7:0]
													:
													8'h 00
												)
        									),

        .clk                                (X_512x96k_1024x48k_Clk),
           
        .Q                                  (X_Control_Port_Read_Reg[7:0])
    );

    //==================================================================================================
    // Combinatorial Blocks:
    // (none)

    //==================================================================================================
    // Synchronous Blocks:
    // (none)
        
    //==================================================================================================

endmodule


