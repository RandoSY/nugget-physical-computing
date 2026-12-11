<img src="PIC12F1571_Lab_Logo.png" width="180" alt="PIC12F1571 Phototropic Ultrasonic Robot Badge" />

# PIC12F1571 11-Exercise Laboratory — From GCBASIC to Real Compiled Assembly & Robotics (`v1.4.1`)

**Eleven staged Enhanced Mid-Range PIC12F1571 laboratories (GPIO through 16-bit PWM and a DRV8833 + HC-SR04 phototropic 2WD robot capstone) comparing GCBASIC source side-by-side with genuine GCBASIC `/K:A` compiler-output assembly.**

* **Public Exhibit (Project Atlas):** https://randosy.github.io/project-atlas/atlas/pic12f1571-learning-labs/
* **Target Hardware:** Microchip PIC12F1571 (`32 MHz INTOSC`, $T_{cy} = 125\text{ ns}$, `1,024` words Flash, `128` B RAM)
* **Compiler & Debugger:** GCBASIC (`2026.11.26` Build 1681, `/NP /K:A /A:GCASM`) → MPLAB X `v6.25` + Microchip SNAP (`#config LVP = ON`)

---

## Position on the Nugget Physical Computing Ladder

1. **Rung 0 — [1-Bit Curriculum](https://randosy.github.io/project-atlas/atlas/one-bit/):** 555 timing, 7400 latches, observable single-bit state.
2. **Rung 1 — [PIC10F200 Minimal Computation Lab](https://randosy.github.io/project-atlas/atlas/minimal-computation-lab/):** 12-bit Baseline core (256 words, 16 B RAM, instruction-level simulator).
3. **Rung 2 — PIC12F1571 11-Exercise Laboratory (this package):** 14-bit Enhanced Mid-Range silicon (`LATA`, banked SFRs, Linear Data Memory `FSR0`, Timer0 ISR, 10-bit ADC, 5-bit DAC + Comparator, 16-bit PWMs + `APFCON` routing, Microchip SNAP debugging, and 2WD robot capstone).
4. **Rung 3 — [MSP430G2553 Learning Labs](../msp430g2553-learning-labs/):** 16-bit bare-metal C, assembly, and PDP-11 ISA bridge.

---

## Downloads & Documentation

* **[16-Page Laboratory Manual (`PIC12F1571_11_Lab_Manual_v1.4.1.pdf`)](docs/PIC12F1571_11_Lab_Manual_v1.4.1.pdf)** — Dedicated page per lab (Labs 1–10) comparing `.gcb` verbatim against real GCBASIC `/K:A` compiled `.asm`, Page 2 `__CONFIG` & `INITSYS` boilerplate accommodation, Lab 11 Capstone write-up + assembly highlights, and Appendices A–B.
* **[Lab 11 Engineering Schematic (`Lab11_Phototropic_Bot_Schematic_v1.4.1.pdf`)](docs/Lab11_Phototropic_Bot_Schematic_v1.4.1.pdf)** — Single-page A4 landscape schematic (5V LDO + 6–7.4V motor rail isolation, ratiometric LDR bridge, `APFCON` `PWM1→RA5` / `PWM2→RA4`, dedicated SNAP ICSP header, DRV8833 + TT gearmotors, BOM < $15, bench bring-up checklist).
* **[MPLAB X v6.25 Workflow Guide (`GCBASIC_to_MPLAB_X_Workflow_v1.4.1.pdf`)](docs/GCBASIC_to_MPLAB_X_Workflow_v1.4.1.pdf)** — Single-page reference for `/K:A` traceability, Simulator (Stimulus, Logic Analyzer, Stopwatch), and SNAP debugging.
* **[Complete Release Bundle (`PIC12F1571_11_Lab_Complete_Bundle_v1.4.1.zip`)](downloads/PIC12F1571_11_Lab_Complete_Bundle_v1.4.1.zip)** — All PDFs, logo, 11 `.gcb` sources, `README.md`, and `CHANGELOG.md`.

---

## Exercises & Verified GCBASIC Compilation Summary

| Lab | Title & Focus | Source | Flash (Words) | RAM (Bytes) |
| --- | --- | --- | --- | --- |
| **Lab 1** | The Atomic Bit Flip (`TRISA`, `LATA`) | [lab01_atomic_led.gcb](source/lab01_atomic_led.gcb) | 27 / 1,024 (2.64%) | 0 / 128 (0.00%) |
| **Lab 2** | Deterministic Cycle-Counting Delays (`Delay_MS`) | [lab02_blink_delay.gcb](source/lab02_blink_delay.gcb) | 56 / 1,024 (5.47%) | 1 / 128 (0.78%) |
| **Lab 3** | Conditional Skip Logic (`ANSELA`, `PORTA.1`) | [lab03_button_skip.gcb](source/lab03_button_skip.gcb) | 34 / 1,024 (3.32%) | 0 / 128 (0.00%) |
| **Lab 4** | Indirect Memory Addressing (`FSR0H:L`, `INDF0`, `0x2067`) | [lab04_fsr_array.gcb](source/lab04_fsr_array.gcb) | 55 / 1,024 (5.37%) | 11 / 128 (8.59%) |
| **Lab 5** | Hardware Timer0 Overflow Polling (`8.192 ms`) | [lab05_timer0_poll.gcb](source/lab05_timer0_poll.gcb) | 78 / 1,024 (7.62%) | 4 / 128 (3.12%) |
| **Lab 6** | Hardware Interrupts & Context Saving (`ORG 4`) | [lab06_timer0_isr.gcb](source/lab06_timer0_isr.gcb) | 120 / 1,024 (11.72%) | 8 / 128 (6.25%) |
| **Lab 7** | 10-Bit Analog-to-Digital Conversion (`ReadAD10(AN3)`) | [lab07_adc_threshold.gcb](source/lab07_adc_threshold.gcb) | 168 / 1,024 (16.41%) | 6 / 128 (4.69%) |
| **Lab 8** | 5-Bit DAC & Analog Comparator (`DACCON0/1`, `C1IN0-`) | [lab08_dac_comparator.gcb](source/lab08_dac_comparator.gcb) | 37 / 1,024 (3.61%) | 0 / 128 (0.00%) |
| **Lab 9** | Independent 16-Bit Hardware PWM (`APFCON.P1SEL=1 → RA5`, 10 kHz) | [lab09_hardware_pwm1.gcb](source/lab09_hardware_pwm1.gcb) | 45 / 1,024 (4.39%) | 0 / 128 (0.00%) |
| **Lab 10** | Phase-Shifted (180° Interleaved) PWMs (`PWMLD`/`PWMEN`, 20 kHz) | [lab10_phase_shifted_pwm.gcb](source/lab10_phase_shifted_pwm.gcb) | 66 / 1,024 (6.45%) | 0 / 128 (0.00%) |
| **Lab 11** | Capstone: Phototropic 2WD Robot (`DRV8833` + PID + Optional `HC-SR04`) | [lab11_phototropic_bot.gcb](source/lab11_phototropic_bot.gcb) | 535–733 / 1,024 | 28–34 / 128 |

### Lab 11 Verified Build Matrix (all 4 flag combinations)
* `USE_PID = 0, USE_SONAR = 0`: **535 / 1,024** words (52.25%), **28 / 128** bytes RAM (21.87%)
* `USE_PID = 1, USE_SONAR = 0` *(default Phase 1)*: **665 / 1,024** words (64.94%), **32 / 128** bytes RAM (25.00%)
* `USE_PID = 0, USE_SONAR = 1`: **603 / 1,024** words (58.89%), **30 / 128** bytes RAM (23.44%)
* `USE_PID = 1, USE_SONAR = 1` *(full PID + Phase 2 HC-SR04)*: **733 / 1,024** words (71.58%), **34 / 128** bytes RAM (26.56%)

---

## Verification & Qualification Status

* **Compiled & verified:** All 11 `.gcb` files and all 4 Lab 11 build-flag variants compiled cleanly with **GCBASIC 2026.11.26 (Build 1681 / GCASM)**, passed Intel HEX checksum validation, and passed automated `.asm` silicon-register verification against `12f1571.dat` (`DACCON0/1`, `CM1CON1`, `APFCON` `P1SEL`/`P2SEL`, Bank 27 `PWM1`/`PWM2`, `PWMLD`/`PWMEN`, and `Timer1` echo capture).
* **Hardware bench qualification:** Physical bench verification on a PIC12F1571 + Microchip SNAP + DRV8833 chassis remains the student/instructor laboratory bring-up step (see [CHANGELOG.md](CHANGELOG.md) and the Schematic bring-up checklist).
