## CommonModule_16Daisy Constraints
## Target: Spartan-7 XC7S25T-FTG196C

## ── Configuration ──────────────────────────────────────────────────────────

set_property CONFIG_MODE SPIx4 [current_design]
set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]

## ── I/O Standards ──────────────────────────────────────────────────────────

## All ports use LVCMOS33; add specific overrides below if any differ.
set_property IOSTANDARD LVCMOS33 [get_ports *]

## ── Pin Assignments ────────────────────────────────────────────────────────

## Power LED
set_property PACKAGE_PIN A12 [get_ports X_LED_Power_Grn_d]

## BPM serial links (upstream / downstream)
set_property PACKAGE_PIN A4  [get_ports A_UP_BPM_Rx]
set_property PACKAGE_PIN B2  [get_ports SH_UP_BPM_Tx]
set_property PACKAGE_PIN A5  [get_ports A_DN_BPM_Rx]
set_property PACKAGE_PIN B3  [get_ports SH_DN_BPM_Tx]

## SPI (MPU0)
set_property PACKAGE_PIN P11 [get_ports A_MPU0_SPI1_MOSI]
set_property PACKAGE_PIN P3  [get_ports A_MPU0_SPI1_CLK]

## Serial data outputs
set_property PACKAGE_PIN B6  [get_ports X_SerDat_Out_E]
set_property PACKAGE_PIN C5  [get_ports X_ParDat_Stb_E]
set_property PACKAGE_PIN C4  [get_ports X_SerClk_Out_E]

## Test-Board signals for off-board 7-segs and tact switches
set_property PACKAGE_PIN C14 [get_ports X_Test_SerDat_Out_A]
set_property PACKAGE_PIN D12 [get_ports X_Test_ParDat_Stb_A]
set_property PACKAGE_PIN C12 [get_ports X_Test_SerClk_Out_A]

## Button shift register
set_property PACKAGE_PIN B14 [get_ports A_Test_Button_ShiftDat]
set_property PACKAGE_PIN A13 [get_ports X_Button_Sh_H_Ld_L]
set_property PACKAGE_PIN B13 [get_ports X_Button_Shift_Clk]

## Legacy oscilloscope test points — candidates for ILA probe replacement
set_property PACKAGE_PIN E11 [get_ports Test_Point_1]
set_property PACKAGE_PIN D13 [get_ports Test_Point_2]
set_property PACKAGE_PIN E12 [get_ports Test_Point_3]
set_property PACKAGE_PIN D14 [get_ports Test_Point_4]
set_property PACKAGE_PIN B5  [get_ports Close_Test_Point_B5]
set_property PACKAGE_PIN A3  [get_ports Close_Test_Point_A3]

## Crystal oscillator input — 24.576 MHz (256x 96kHz)
set_property PACKAGE_PIN H11 [get_ports XTAL_256x_Pin]

## Upstream raw recovered clock to PLL — 49.152 MHz (512x)
set_property PACKAGE_PIN A2  [get_ports RR_UP_Imp512xClk]

## Upstream PLL clean output — 49.152 MHz (512x)
set_property PACKAGE_PIN G4  [get_ports A_UP_PLL512x]

## ── Clocks ─────────────────────────────────────────────────────────────────

## Crystal: 24.576 MHz (256x 96kHz audio clock)
create_clock -period 40.690 -name XTAL_256x_Pin \
    -waveform {0.000 20.345} [get_ports XTAL_256x_Pin]

## Upstream raw recovered clock into PLL (49.152 MHz, 512x)
create_clock -period 20.345 -name RR_UP_Imp512xClk \
    -waveform {0.000 10.173} [get_ports RR_UP_Imp512xClk]

## Upstream PLL clean output (49.152 MHz, 512x)
create_clock -period 20.345 -name A_UP_PLL512x \
    -waveform {0.000 10.173} [get_ports A_UP_PLL512x]

## BPM serial data stream treated as pseudo-clock for constraint purposes.
## Vivado needs this to correctly suppress timing on paths that touch BPM logic.
create_clock -period 20.345 -name A_UP_BPM_Rx \
    -waveform {0.000 10.173} [get_ports A_UP_BPM_Rx]

## ── Clock Domain Crossings ─────────────────────────────────────────────────
##
## R_ (recovered PLL) and X_ (crystal) domains run simultaneously with no
## phase relationship. -asynchronous correctly reflects that both clocks are
## active at the same time and suppresses inter-domain timing analysis.

set_clock_groups -asynchronous \
    -group [get_clocks -include_generated_clocks A_UP_BPM_Rx] \
    -group [get_clocks -include_generated_clocks X_4096xClk_unbuff]

set_clock_groups -asynchronous \
    -group [get_clocks -include_generated_clocks R_UP_Imp512xClk_unbuff] \
    -group [get_clocks -include_generated_clocks X_512xClk_unbuff]

set_clock_groups -asynchronous \
    -group [get_clocks -include_generated_clocks R_UP_Imp1024xClk_unbuff] \
    -group [get_clocks -include_generated_clocks X_1024xClk_unbuff]

## Cross-frequency pairs — suppress timing between R_ and X_ at different rates.
set_clock_groups -asynchronous \
    -group [get_clocks -include_generated_clocks R_UP_Imp512xClk_unbuff] \
    -group [get_clocks -include_generated_clocks X_1024xClk_unbuff]

set_clock_groups -asynchronous \
    -group [get_clocks -include_generated_clocks R_UP_Imp1024xClk_unbuff] \
    -group [get_clocks -include_generated_clocks X_512xClk_unbuff]

## ── Synchronizer Flip-Flops ────────────────────────────────────────────────
##
## All four Retime*/Retimer* modules use the same two-flip-flop synchronizer
## structure: Intermediate_reg (first stage) and Sync_Out_reg / Sync_Out_Reg
## (second stage). ASYNC_REG keeps both stages in the same slice and prevents
## the optimizer from touching them.
##
## Note: Retimer_Variable_Width uses Sync_Out_Reg (capital R);
##       the three Retime_*Edge modules use Sync_Out_reg (lowercase r).
##       Sync_Out_Delay_reg is the edge-detect third stage — not a synchronizer,
##       intentionally excluded.
##
## If Q_reg is not the correct sub-register name, verify with:
##   get_cells -hierarchical -filter {NAME =~ */Intermediate_reg/*}
## in the Vivado Tcl console after synthesis.

set_property ASYNC_REG TRUE \
    [get_cells -hierarchical -filter {NAME =~ */Intermediate_reg/Q_reg*}]

set_property ASYNC_REG TRUE \
    [get_cells -hierarchical -filter {NAME =~ */Sync_Out_reg/Q_reg* || \
                                      NAME =~ */Sync_Out_Reg/Q_reg*}]
