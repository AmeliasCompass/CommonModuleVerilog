#---------------------------------------------------------

set_property PACKAGE_PIN A12 [get_ports LED_Power_A]

set_property IOSTANDARD LVCMOS33 [get_ports LED_Power_A]

#---------------------------------------------------------

set_property PACKAGE_PIN C4 [get_ports X_SerDat_Out_E]
set_property PACKAGE_PIN C5 [get_ports X_ParDat_Stb_E]
set_property PACKAGE_PIN B6 [get_ports X_SerClk_Out_E]

set_property IOSTANDARD LVCMOS33 [get_ports X_SerDat_Out_E]
set_property IOSTANDARD LVCMOS33 [get_ports X_ParDat_Stb_E]
set_property IOSTANDARD LVCMOS33 [get_ports X_SerClk_Out_E]

#---------------------------------------------------------

set_property PACKAGE_PIN C14 [get_ports X_Test_SerDat_Out_A]
set_property PACKAGE_PIN D12 [get_ports X_Test_ParDat_Stb_A]
set_property PACKAGE_PIN C12 [get_ports X_Test_SerClk_Out_A]

set_property IOSTANDARD LVCMOS33 [get_ports X_Test_SerDat_Out_A]
set_property IOSTANDARD LVCMOS33 [get_ports X_Test_ParDat_Stb_A]
set_property IOSTANDARD LVCMOS33 [get_ports X_Test_SerClk_Out_A]

#---------------------------------------------------------

set_property PACKAGE_PIN B14 [get_ports A_Button_ShiftDat]
set_property PACKAGE_PIN A13 [get_ports X_Button_Sh_H_Ld_L]
set_property PACKAGE_PIN B13 [get_ports X_Button_Shift_Clk]

set_property IOSTANDARD LVCMOS33 [get_ports A_Button_ShiftDat]
set_property IOSTANDARD LVCMOS33 [get_ports X_Button_Sh_H_Ld_L]
set_property IOSTANDARD LVCMOS33 [get_ports X_Button_Shift_Clk]

#---------------------------------------------------------

set_property PACKAGE_PIN E11 [get_ports Test_Point_1]
set_property PACKAGE_PIN D13 [get_ports Test_Point_2]
set_property PACKAGE_PIN E12 [get_ports Test_Point_3]
set_property PACKAGE_PIN D14 [get_ports Test_Point_4]

set_property IOSTANDARD LVCMOS33 [get_ports Test_Point_1]
set_property IOSTANDARD LVCMOS33 [get_ports Test_Point_2]
set_property IOSTANDARD LVCMOS33 [get_ports Test_Point_3]
set_property IOSTANDARD LVCMOS33 [get_ports Test_Point_4]

#---------------------------------------------------------

set_property PACKAGE_PIN H11 [get_ports XTAL_256x96k_512x48k_Pin]

create_clock -period 40.690 -name XTAL_256x96k_512x48k_Pin -waveform {0.000 20.345} [get_ports XTAL_256x96k_512x48k_Pin]

set_property IOSTANDARD LVCMOS33 [get_ports XTAL_256x96k_512x48k_Pin]

#---------------------------------------------------------

set_property CONFIG_MODE SPIx4 [current_design]
set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]
