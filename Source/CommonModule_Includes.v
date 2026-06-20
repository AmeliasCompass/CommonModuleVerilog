//===================================================================================================================================================
// Control Port

    //-----------------------------------------------------------------------------------------------------------------------------------------------
	// Internal Memory Map (from Control Port's Point-of-View)

		`define COMMONMODULE_CPU_BUSY_WORDADDR	6'h 01			 
		`define COMMONMODULE_SHIFTREG_WORDADDR	6'h 02				// All MIDI messages are written to this shift register location.		
		`define COMMONMODULE_USB_DEVICE_ID_WORDADDR	6'h 03				
		`define COMMONMODULE_TESTREG_WORDADDR		6'h 04			 
		
    //-----------------------------------------------------------------------------------------------------------------------------------------------

//	Parameter Group ID:
//	$0x (where x is a number from 0 to 4, used to select one of five internal targets for the message being sent)

//		$00	Pedal or Button Input 1 - we want to edit one of the parameters associated with TRS Input 1
//		$01	Pedal or Button Input 2 - we want to edit one of the parameters associated with TRS Input 2
//...
//...
//		$08	Internal MIDI Patch Bay - we want to edit one of the parameters associated with MIDI routing

		`define CP_PEDAL0_PARAMGROUP				4'h 0			 
		`define CP_PEDAL1_PARAMGROUP				4'h 1			 
		`define CP_PEDAL2_PARAMGROUP				4'h 2			 
		`define CP_PEDAL3_PARAMGROUP				4'h 3			 
		`define CP_PEDAL4_PARAMGROUP				4'h 4			 
		`define CP_PEDAL5_PARAMGROUP				4'h 5			 
		`define CP_PEDAL6_PARAMGROUP				4'h 6			 
		`define CP_PEDAL7_PARAMGROUP				4'h 7
					 
		`define CP_PATCHBAY_MISC_PARAMGROUP			4'h 8			 

    //------------------------------------------------------------------------------------

//	Parameter ID and the Parameter Value, each in its own byte.  
//	The meaning of the Parameter Value byte is different depending on the Parameter Group and Parameter ID selection:

//		For Pedal/Button groups (there are eight of these):
//		Parameter ID:								Parameter Value:				
		`define CP_MIDICHAN_PARAMNUM				4'h 0                      
		`define CP_CCNUM_PARAMNUM					4'h 1                      
		`define CP_WORLD_RECORD_LO_PARAMNUM_8LSB	4'h 2	// Not accessible by Control Port - just save/recall to/from flash                      
		`define CP_WORLD_RECORD_LO_PARAMNUM_8MSB	4'h 3	// Not accessible by Control Port - just save/recall to/from flash                      
		`define CP_WORLD_RECORD_HI_PARAMNUM_8LSB	4'h 4	// Not accessible by Control Port - just save/recall to/from flash                      
		`define CP_WORLD_RECORD_HI_PARAMNUM_8MSB	4'h 5	// Not accessible by Control Port - just save/recall to/from flash                      
		`define CP_POLARITY_PARAMNUM				4'h 6                      
		`define CP_BUTTON_MODE_PARAMNUM				4'h 7                      
		`define CP_BUTTON_TOGGLE_PARAMNUM			4'h 8                      
		`define CP_AUTO_REPEAT_PARAMNUM				4'h 9
		`define CP_POSTSCALEMAX_PARAMNUM			4'h A	// LAST_READBACK_PARAM_PER_PEDAL must be set to this value (last per-pedal parameter
															// that is saved to flash).  Make sure to change X_SysExFromMIDI_NonFlashParam_d and
															// X_SysExFromUSB_NonFlashParam_d equations if more flash-saved parameters are added.

		`define CP_CALIBRATION_PARAMNUM				4'h B	// Not saved to flash.  Not restored from flash.                     
		`define CP_QUERY_PARAMNUM					4'h C	// Not saved to flash.  Not restored from flash.
//		`define CP_RAMP_CURRENT_POS_PARAMNUM		4'h D	// Not saved to flash.  Not restored from flash.


//		For the Global Group (just one group that includes MIDI Patch Bay and miscellaneous parameters):
//		Parameter ID:								Parameter Value:				

		`define CP_PATCHBAY_PEDALS_TO_MIDI			4'h 0			 
		`define CP_PATCHBAY_PEDALS_TO_USB			4'h 1			 
		`define CP_PATCHBAY_MIDI_TO_MIDI			4'h 2			 
		`define CP_PATCHBAY_MIDI_TO_USB				4'h 3			 
		`define CP_PATCHBAY_USB_TO_MIDI				4'h 4			 

		`define CP_MISC_POWER_OVER_MIDI_EN			4'h 5			 
		`define CP_MISC_AUTOREPEAT_RATE				4'h 6			 
		`define CP_MISC_USB_DEVICE_ID				4'h 7
		`define CP_MISC_VERILOG_VERSION_NUM_LS		4'h 8	// See X_Default_Parameter_Values_d of the Parameter Module, where the value is set	
		`define CP_MISC_VERILOG_VERSION_NUM_MS		4'h 9	// See X_Default_Parameter_Values_d of the Parameter Module, where the value is set
															// LAST_READBACK_PARAM_GLOBAL must be set to this value (last global parameter number
															// that is saved to flash).
															
															// Make sure to change X_SysExFromMIDI_NonFlashParam_d and
															// X_SysExFromUSB_NonFlashParam_d equations if more flash-saved parameters are added.
					 
		`define CP_MISC_READ_REQUEST				4'h A	// Not saved to flash.  Not restored from flash.			 
		`define CP_MISC_RESET_DEFAULTS				4'h B	// Not saved to flash.  Not restored from flash.			 

		`define CP_MISC_RESPOND_ID_PARAMNUM			4'h F	// Not saved to flash.  Not restored from flash.
															// When we send back our Individual ID in response to a readback request, we send it
															// using a different paramnum.

    //-----------------------------------------------------------------------------------------------------------------------------------------------

		`define	LAST_PARAMETER_NUMBER				8'h 89	// Address of highest numbered parameter of global group that is saved to flash.

		`define EEPROM_LAST_READ_WORD				8'h 89	// Set this the same as LAST_PARAMETER_NUMBER, just above						
		`define EEPROM_LAST_WRITE_WORD				8'h 8B	// Set this to be 2 more than EEPROM_Last_Read_Word, just above 
															// (because write message sends two more bytes)						

		`define LAST_READBACK_GROUP					4'h 8	// First digit of EEPROM_LAST_READ_WORD, above
					 
		`define LAST_READBACK_PARAM_PER_PEDAL		4'h A	// Highest numbered parameter of pedal/button groups that is saved to flash.
															// See paramnums, above			 
		`define LAST_READBACK_PARAM_GLOBAL			4'h 9	// Highest numbered parameter of global group that is saved to flash.
															// See paramnumbs, above			 

    //-----------------------------------------------------------------------------------------------------------------------------------------------
	
	`define	RAMPREG0_CC_NUM							7'h 70
	`define	RAMPREG1_CC_NUM							7'h 71
	`define	RAMPREG2_CC_NUM							7'h 72
	`define	RAMPREG3_CC_NUM							7'h 73
	`define	RAMPREG4_CC_NUM							7'h 74
	`define	RAMPREG5_CC_NUM							7'h 75
	`define	RAMPREG6_CC_NUM							7'h 76
	`define	RAMPREG7_CC_NUM							7'h 77
/*
    //-----------------------------------------------------------------------------------------------------------------------------------------------
	// EEPROM Memory Map:

	// In Rev 2.3, there's been a unification of memory maps, so the following comments no longer apply:

	// The EEPROM is packed more densely than the CP Address Space.  For example, the Control Port gives individual bits their
	// own address, but they are all packed together to be stored in the EEPROM.  And then, even though we've carved the EEPROM
	// into parameter groups to store the four inputs' parameters, we stuff the miscellaneous or global functions into arbitrarily
	// assigned upper parameter numbers not being used by the pedal/button inputs.

	`define EEPROM_PEDAL0_PARAM_GROUP				2'h 0                      
	`define EEPROM_PEDAL1_PARAM_GROUP				2'h 1                      
	`define EEPROM_PEDAL2_PARAM_GROUP				2'h 2                      
	`define EEPROM_PEDAL3_PARAM_GROUP				2'h 3                      

    //------------------------------------------------------------------------------------

	`define EEPROM_MIDICHAN_PARAMNUM				3'h 0                      
	`define EEPROM_CCNUM_PARAMNUM					3'h 1                      
	`define EEPROM_WORLD_RECORD_LO_PARAMNUM			3'h 2                      
	`define EEPROM_WORLD_RECORD_HI_PARAMNUM			3'h 3
	 
//	`define AVAILABLE								3'h 4 
//	`define AVALIABLE								3'h 5 
	                     
//	`define UNAVAILABLE	3'h 6
 
		`define EEPROM_PATCHBAY_PARAMNUM			3'h 6	// Bank2: Patch Bay                      
		`define EEPROM_REPEATRATE_PARAMNUM			3'h 6	// Bank3: Auto Repeat Rate                      

//	`define UNABAILABLE	3'h 7
 
		`define EEPROM_POLARITY_PARAMNUM			3'h 7	// Bank0: Polarity
		`define EEPROM_BUTTON_MODE_PARAMNUM			3'h 7	// Bank1: ButtonMode
		`define EEPROM_BUTTON_TOGGLE_PARAMNUM		3'h 7	// Bank2: ButtonToggle
		`define EEPROM_AUTO_REPEAT_PARAMNUM			3'h 7	// Bank3: AutoRepeat
*/

	// These must match the order in which the request latches are applied to the message queue:

	`define 		LOAD_DEFAULTS_RAM_ACCESS_TYPE	5'h 00			 
	`define 		FLASH_RESTORE_RAM_ACCESS_TYPE	5'h 01			 
	`define 		FLASH_WRITE_RAM_ACCESS_TYPE		5'h 02			 
	`define 		USB_READBACK_RAM_ACCESS_TYPE	5'h 03			 
	`define 		MIDI_READBACK_RAM_ACCESS_TYPE	5'h 04			 
	`define 		USB_SYSEX_RAM_ACCESS_TYPE		5'h 05			 
	`define 		MIDI_SYSEX_RAM_ACCESS_TYPE		5'h 06			 
	`define 		UNUSED_RAM_ACCESS_TYPE			5'h 07			 

	`define 		PED0_MAX_RAM_ACCESS_TYPE		5'h 08			 
	`define 		PED1_MAX_RAM_ACCESS_TYPE		5'h 09			 
	`define 		PED2_MAX_RAM_ACCESS_TYPE		5'h 0A			 
	`define 		PED3_MAX_RAM_ACCESS_TYPE		5'h 0B			 
	`define 		PED4_MAX_RAM_ACCESS_TYPE		5'h 0C			 
	`define 		PED5_MAX_RAM_ACCESS_TYPE		5'h 0D			 
	`define 		PED6_MAX_RAM_ACCESS_TYPE		5'h 0E			 
	`define 		PED7_MAX_RAM_ACCESS_TYPE		5'h 0F			 

	`define 		PED0_MIN_RAM_ACCESS_TYPE		5'h 10			 
	`define 		PED1_MIN_RAM_ACCESS_TYPE		5'h 11			 
	`define 		PED2_MIN_RAM_ACCESS_TYPE		5'h 12		 
	`define 		PED3_MIN_RAM_ACCESS_TYPE		5'h 13		 
	`define 		PED4_MIN_RAM_ACCESS_TYPE		5'h 14			 
	`define 		PED5_MIN_RAM_ACCESS_TYPE		5'h 15			 
	`define 		PED6_MIN_RAM_ACCESS_TYPE		5'h 16			 
	`define 		PED7_MIN_RAM_ACCESS_TYPE		5'h 17			 
					 
//===================================================================================================================================================