# Changelog — PIC12F1571 Laboratory Bundle

## [v1.4.1] - 2026-12-11
### Fixed
- **Lab 8 (`lab08_dac_comparator.gcb`):** Fixed register names from `DAC1CON0`/`DAC1CON1` to PIC12F1571's `DACCON0`/`DACCON1` (eliminating silent RAM variable allocation) and corrected `CM1CON1` (`0b00010000`) to select `C1IN0-` (`RA1`) instead of `C1IN1-` (`RA4`).
- **Lab 9 (`lab09_hardware_pwm1.gcb`):** Replaced unsupported `HPWM` with direct Bank 27 `PWM1` register initialization (`PR = 3199` for exact 10.0 kHz, `PWM1PH = 0`), and set `P1SEL = 1` (`APFCON<0>`) to route `PWM1` to `RA5` (Pin 2) keeping `RA0`/`RA1` SNAP-safe.
- **Lab 10 (`lab10_phase_shifted_pwm.gcb`):** Replaced unsupported `HPWM` with direct Bank 27 `PWM1`/`PWM2` configuration, added `APFCON = 0b00000011` (`P1SEL = 1` → `RA5`, `P2SEL = 1` → `RA4`), corrected `PWM2DC` to `1200` (`800 + 400` for true 25% duty window), set `PR = 1599` (exact 20.0 kHz), and added atomic `PWMLD`/`PWMEN` synchronization.
- **Lab 11 (`lab11_phototropic_bot.gcb`):** Added `APFCON = 0b00000011` (`P1SEL = 1`, `P2SEL = 1`), mapped `PWM2` (`RA4`) to `leftDuty` and `PWM1` (`RA5`) to `rightDuty` to match the hardware pinout, set `PR = 1599` for exact 20.0 kHz, used atomic `PWMLD`/`PWMEN` updates, and fixed `ReadEchoUs` (`USE_SONAR = 1`) to stop `Timer1` before zeroing and assemble `ReadEchoUs_H:ReadEchoUs` directly without 16-bit multiplication.
- **Updated PDFs (`v1.4.1`):** Regenerated `PIC12F1571_11_Lab_Manual_v1.4.1.pdf` (expanded to 16 pages with 1 dedicated page per lab for Labs 1–10, verbatim real GCBASIC `/K:A` compiler-output `.asm` listings across all 11 labs, and a Page 2 boilerplate accommodation for `__CONFIG` & `INITSYS`), `Lab11_Phototropic_Bot_Schematic_v1.4.1.pdf`, and `GCBASIC_to_MPLAB_X_Workflow_v1.4.1.pdf`.

## [v1.4.0] - 2026-12-11
### Added & Changed
- **Complete 11-Exercise Manual (`PIC12F1571_11_Lab_Manual_v1.4.0.pdf`):** Integrated the full **Lab 11 Capstone** write-up centered on the **DRV8833** dual H-bridge driver, fixed-point signed PID steering, and Phase 2 **HC-SR04** ultrasonic obstacle subsumption (`Timer1` @ 1.0 us/tick).
- **Modern Compiler Naming:** Standardized all compiler references across the manual, workflow PDF (`GCBASIC_to_MPLAB_X_Workflow_v1.4.0.pdf`), and docs to **GCBASIC**.
- **Updated Capstone Source (`lab11_phototropic_bot.gcb`):** Added `#define USE_SONAR` toggle for Phase 2 HC-SR04 ranging on `RA0`/`RA1` alongside DRV8833 PWM1/PWM2 motor control.

## [v1.3.1] - 2026-12-11
- Added `PIC12F1571_Lab_Logo.png` (1024x1024 hexagonal robot badge logo).

## [v1.3.0] - 2026-12-11
- Added initial `lab11_phototropic_bot.gcb` and landscape engineering schematic (`Lab11_Phototropic_Bot_Schematic_v1.3.0.pdf`).

## [v1.2.0] - 2026-12-11
- Datasheet & errata pass across Labs 1–10 (`PWM1CON` `0xD8A`/`0xC0`, `PWM2PHH:L` `0xD91:0xD90`, 5-bit DAC `16/32 = 50% VDD`, `decfsz`, `ANSELA`, `FSR0H<7>`, ICSP contention, `LVP = ON` / `RA3` lock, completed Labs 4 & 6–10 assembly listings).

## [v1.1.0 - v1.1.1] - 2026-12-11
- Full-production manual layout with cover page diagram, TOC, register bit-maps, workflow guide, and glossary.

## [v1.0.0] - 2026-12-11
- Initial 10-exercise PIC12F1571 lab manual and starter bundle.
