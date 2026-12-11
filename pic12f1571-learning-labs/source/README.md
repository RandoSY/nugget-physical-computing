# PIC12F1571 11-Exercise Laboratory Bundle (v1.4.1)

Release Date: 2026-12-11  
Target Hardware: Microchip PIC12F1571 (32 MHz INTOSC, Tcy = 125 ns)  
Compiler / Debugger: GCBASIC -> MPLAB X v6.25 + Microchip SNAP (`#config LVP = ON`)

## Bundle Contents
- `PIC12F1571_11_Lab_Manual_v1.4.1.pdf` — Complete 11-exercise laboratory manual including the **Lab 11 Capstone** (DRV8833 motor driver, fixed-point PID steering, and Phase 2 HC-SR04 ultrasonic subsumption), corrected PIC12F1571 `APFCON`/`DACCON0`/`Bank 27 PWM` register bit-maps, complete assembly listings, GCBASIC-to-MPLAB X workflow, and glossary.
- `GCBASIC_to_MPLAB_X_Workflow_v1.4.1.pdf` — Single-page shareable guide for `/K:A` traceability, MPLAB X Simulator (Stimulus, Logic Analyzer, Stopwatch), and SNAP hardware-in-the-loop debugging.
- `Lab11_Phototropic_Bot_Schematic_v1.4.1.pdf` — Single-page landscape A4 engineering schematic for the Lab 11 Capstone (DRV8833 dual H-bridge, `APFCON` `PWM2→RA4`/`PWM1→RA5` routing, 5V LDO, ratiometric LDR bridge, dedicated SNAP ICSP header, BOM, and bring-up checklist).
- `PIC12F1571_Lab_Logo.png` — High-resolution (1024x1024) hexagonal badge graphic logo for the PIC12F1571 phototropic ultrasonic 2WD robot laboratory.
- `CHANGELOG.md` — Semantic version history (`v1.0.0` through `v1.4.1`).
- `lab01_atomic_led.gcb` through `lab10_phase_shifted_pwm.gcb` — Core 10 GCBASIC exercises.
- `lab11_phototropic_bot.gcb` — Lab 11 Capstone (`v1.4.1`): Phototropic 2WD light-seeking robot with toggleable fixed-point PID (`#define USE_PID`) and optional Phase 2 HC-SR04 ultrasonic obstacle stop (`#define USE_SONAR`).

## Quick Windows 11 PowerShell Compilation (with `/K:A`)
```powershell
$gcb = "C:\GCstudio\gcbasic\gcbasic.exe"
Get-ChildItem -Filter "lab*.gcb" | ForEach-Object {
    & $gcb /NP /K:A /A:GCASM $_.FullName
}
```
