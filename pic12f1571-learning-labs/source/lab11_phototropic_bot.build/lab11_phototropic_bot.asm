;Program compiled by GCBASIC (2026.11.26 (Windows 64 bit) : Build 1681) for Microchip MPASM/MPLAB-X Assembler using FreeBASIC 1.07.1/2026-12-01 CRC170
;Need help? 
;  Please donate to help support the operational costs of the project.  Donate via https://gcbasic.com/donate/
;  
;  See the GCBASIC forums at http://sourceforge.net/projects/gcbasic/forums,
;  Check the documentation and Help at http://gcbasic.sourceforge.net/help/,
;or, email us:
;   evanvennn at users dot sourceforge dot net
;********************************************************************************
;   Installation Dir : C:\GCstudio\gcbasic
;   Source file      : C:\Users\rasyoung\Desktop\PIC12F1571_11_Lab_Complete_Bundle_v1.4.0\source\lab11_phototropic_bot.gcb
;   Setting file     : 
;   Preserve mode    : 2
;   Assembler        : GCASM
;   Programmer       : 
;   Output file      : C:\Users\rasyoung\Desktop\PIC12F1571_11_Lab_Complete_Bundle_v1.4.0\source\lab11_phototropic_bot.asm
;   Float Capability : 
;********************************************************************************

;Set up the assembler options (Chip type, clock source, other bits and pieces)
 LIST p=12F1571, r=DEC
 TITLE       "C:\Users\rasyoung\Desktop\PIC12F1571_11_Lab_Complete_Bundle_v1.4.0\source\lab11_phototropic_bot.gcb"
 SUBTITLE    "12-11-2026 11:18:56"
#include <P12F1571.inc>
 __CONFIG _CONFIG1, _CLKOUTEN_OFF & _CP_OFF & _MCLRE_OFF & _WDTE_OFF & _FOSC_INTOSC
 __CONFIG _CONFIG2, _LVP_ON & _PLLEN_OFF & _WRT_OFF

;********************************************************************************

;Set aside memory locations for variables
;  Shared/Access RAM = (SA)
ADCVAL                           EQU      32          ; 0x20
ADCVAL_H                         EQU      33          ; 0x21
ADREADPORT                       EQU      34          ; 0x22
DELAYTEMP                        EQU     112          ; 0x70 (SA)
DELTAU                           EQU      35          ; 0x23
DELTAU_H                         EQU      36          ; 0x24
DTERM                            EQU      37          ; 0x25
DTERM_H                          EQU      38          ; 0x26
ECHOUS                           EQU      39          ; 0x27
ECHOUS_H                         EQU      40          ; 0x28
ERR                              EQU      41          ; 0x29
ERR_H                            EQU      42          ; 0x2A
IACCUM                           EQU      43          ; 0x2B
IACCUM_H                         EQU      44          ; 0x2C
ITERM                            EQU      45          ; 0x2D
ITERM_H                          EQU      46          ; 0x2E
LEFTDUTY                         EQU      47          ; 0x2F
LEFTDUTY_H                       EQU      48          ; 0x30
PINGDIV                          EQU      49          ; 0x31
PREVERR                          EQU      50          ; 0x32
PREVERR_H                        EQU      51          ; 0x33
PTERM                            EQU      52          ; 0x34
PTERM_H                          EQU      53          ; 0x35
READAD10                         EQU      54          ; 0x36
READAD10_H                       EQU      55          ; 0x37
RIGHTDUTY                        EQU      56          ; 0x38
RIGHTDUTY_H                      EQU      57          ; 0x39
SYSBYTETEMPX                     EQU     112          ; 0x70 (SA)
SYSDIVLOOP                       EQU     116          ; 0x74 (SA)
SYSDIVMULTA                      EQU     119          ; 0x77 (SA)
SYSDIVMULTA_H                    EQU     120          ; 0x78 (SA)
SYSDIVMULTB                      EQU     123          ; 0x7B (SA)
SYSDIVMULTB_H                    EQU     124          ; 0x7C (SA)
SYSDIVMULTX                      EQU     114          ; 0x72 (SA)
SYSDIVMULTX_H                    EQU     115          ; 0x73 (SA)
SYSINTEGERTEMPA                  EQU     117          ; 0x75 (SA)
SYSINTEGERTEMPA_H                EQU     118          ; 0x76 (SA)
SYSINTEGERTEMPB                  EQU     121          ; 0x79 (SA)
SYSINTEGERTEMPB_H                EQU     122          ; 0x7A (SA)
SYSINTEGERTEMPX                  EQU     112          ; 0x70 (SA)
SYSINTEGERTEMPX_H                EQU     113          ; 0x71 (SA)
SYSSIGNBYTE                      EQU     125          ; 0x7D (SA)
SYSTEMP1                         EQU      58          ; 0x3A
SYSTEMP1_H                       EQU      59          ; 0x3B
SYSTEMP2                         EQU      60          ; 0x3C
SYSWAITTEMP10US                  EQU     117          ; 0x75 (SA)
SYSWORDTEMPA                     EQU     117          ; 0x75 (SA)
SYSWORDTEMPA_H                   EQU     118          ; 0x76 (SA)
SYSWORDTEMPB                     EQU     121          ; 0x79 (SA)
SYSWORDTEMPB_H                   EQU     122          ; 0x7A (SA)
SYSWORDTEMPX                     EQU     112          ; 0x70 (SA)
SYSWORDTEMPX_H                   EQU     113          ; 0x71 (SA)
TMRNUMBER                        EQU      61          ; 0x3D
TMRPRES                          EQU      62          ; 0x3E
TMRSOURCE                        EQU      63          ; 0x3F

;********************************************************************************

;Alias variables
SYSREADAD10WORD EQU 54
SYSREADAD10WORD_H EQU 55

;********************************************************************************

;Bit aliases to system variables

;********************************************************************************

;Vectors
	ORG	0
	pagesel	BASPROGRAMSTART
	goto	BASPROGRAMSTART
	ORG	4
	retfie

;********************************************************************************

;Program_memory_page: 0
	ORG	5
BASPROGRAMSTART
;Call initialisation routines
	call	INITSYS

;Start_of_the_main_program
;Lab 11 (Capstone): Phototropic 2WD Light-Seeking Robot (DRV8833 + Optional HC-SR04)
;Release: v1.4.1 (2026-12-11)
;Compiler: GCBASIC -> MPLAB X v6.25 + Microchip SNAP (#config LVP = ON)
;Target: PIC12F1571 @ 32 MHz (Tcy = 125 ns)
;Hardware:
;RA2 (Pin 5 / AN2)               -> Midpoint of Ratiometric LDR_L / LDR_R Bridge + 0.1uF EMI cap
;RA4 (Pin 3 / PWM2 via P2SEL=1)  -> DRV8833 AIN1 (AIN2=GND) -> Left Wheel (M1)
;RA5 (Pin 2 / PWM1 via P1SEL=1)  -> DRV8833 BIN1 (BIN2=GND) -> Right Wheel (M2)
;DRV8833 EEP/nSLEEP -> +5V VDD; VM -> 6V-7.4V Battery + 100uF cap
;RA0 / RA1 / RA3    -> Dedicated Microchip SNAP ICSP in Phase 1 (USE_SONAR=0)
;Phase 2 (USE_SONAR=1): RA0=HC-SR04 TRIG (1k), RA1=ECHO (4.7k-10k)
;APFCON = 0b00000011       ' P1SEL=1 (PWM1 -> RA5 Right), P2SEL=1 (PWM2 -> RA4 Left)
	movlw	3
	banksel	APFCON
	movwf	APFCON
;Dir PORTA.2 In             ' AN2: Ratiometric LDR bridge midpoint
	banksel	TRISA
	bsf	TRISA,2
;Dir PORTA.4 Out            ' PWM2: DRV8833 AIN1 (Left Motor)
	bcf	TRISA,4
;Dir PORTA.5 Out            ' PWM1: DRV8833 BIN1 (Right Motor)
	bcf	TRISA,5
;ANSA2 = 1                  ' Analog mode on RA2
	banksel	ANSELA
	bsf	ANSELA,ANSA2
;--- Initialize 16-bit PWM2 (Left, RA4) & PWM1 (Right, RA5) @ 20.0 kHz (PR = 1599 = 0x063F) ---
;PWM1CLKCON = 0x00 : PWM2CLKCON = 0x00
	banksel	PWM1CLKCON
	clrf	PWM1CLKCON
;PWM1CLKCON = 0x00 : PWM2CLKCON = 0x00
	clrf	PWM2CLKCON
;PWM1PRH = 0x06 : PWM1PRL = 0x3F
	movlw	6
	movwf	PWM1PRH
;PWM1PRH = 0x06 : PWM1PRL = 0x3F
	movlw	63
	movwf	PWM1PRL
;PWM2PRH = 0x06 : PWM2PRL = 0x3F
	movlw	6
	movwf	PWM2PRH
;PWM2PRH = 0x06 : PWM2PRL = 0x3F
	movlw	63
	movwf	PWM2PRL
;PWM1PHH = 0x00 : PWM1PHL = 0x00
	clrf	PWM1PHH
;PWM1PHH = 0x00 : PWM1PHL = 0x00
	clrf	PWM1PHL
;PWM2PHH = 0x00 : PWM2PHL = 0x00
	clrf	PWM2PHH
;PWM2PHH = 0x00 : PWM2PHL = 0x00
	clrf	PWM2PHL
;PWM1DCH = 0x03 : PWM1DCL = 0x20
	movlw	3
	movwf	PWM1DCH
;PWM1DCH = 0x03 : PWM1DCL = 0x20
	movlw	32
	movwf	PWM1DCL
;PWM2DCH = 0x03 : PWM2DCL = 0x20
	movlw	3
	movwf	PWM2DCH
;PWM2DCH = 0x03 : PWM2DCL = 0x20
	movlw	32
	movwf	PWM2DCL
;PWM1TMRH = 0x00 : PWM1TMRL = 0x00
	clrf	PWM1TMRH
;PWM1TMRH = 0x00 : PWM1TMRL = 0x00
	clrf	PWM1TMRL
;PWM2TMRH = 0x00 : PWM2TMRL = 0x00
	clrf	PWM2TMRH
;PWM2TMRH = 0x00 : PWM2TMRL = 0x00
	clrf	PWM2TMRL
;PWM1CON   = 0x40 : PWM2CON   = 0x40
	movlw	64
	movwf	PWM1CON
;PWM1CON   = 0x40 : PWM2CON   = 0x40
	movlw	64
	movwf	PWM2CON
;PWMLD     = 0x03
	movlw	3
	movwf	PWMLD
;PWMEN     = 0x03
	movlw	3
	movwf	PWMEN
;--- Deterministic Control Loop Pacing: Timer0 @ 8.192 ms (122 Hz) ---
;InitTimer0 Osc, PS0_256
	movlw	1
	banksel	TMRSOURCE
	movwf	TMRSOURCE
	movlw	7
	movwf	TMRPRES
	call	INITTIMER0200
;StartTimer 0
	clrf	TMRNUMBER
	call	STARTTIMER
;Dim adcVal    As Word
;Dim echoUs    As Word
;Dim err       As Integer
;Dim prevErr   As Integer
;Dim iAccum    As Integer
;Dim pTerm     As Integer
;Dim iTerm     As Integer
;Dim dTerm     As Integer
;Dim deltaU    As Integer
;Dim leftDuty  As Integer
;Dim rightDuty As Integer
;Dim pingDiv   As Byte
;prevErr = 0 : iAccum = 0 : pingDiv = 0 : echoUs = TIMEOUT_US
	clrf	PREVERR
	clrf	PREVERR_H
;prevErr = 0 : iAccum = 0 : pingDiv = 0 : echoUs = TIMEOUT_US
	clrf	IACCUM
	clrf	IACCUM_H
;prevErr = 0 : iAccum = 0 : pingDiv = 0 : echoUs = TIMEOUT_US
	clrf	PINGDIV
;prevErr = 0 : iAccum = 0 : pingDiv = 0 : echoUs = TIMEOUT_US
	movlw	152
	movwf	ECHOUS
	movlw	58
	movwf	ECHOUS_H
;Do
SysDoLoop_S1
;If TMR0IF = 1 Then
	btfss	INTCON,TMR0IF
	goto	ENDIF1
;TMR0IF = 0
	bcf	INTCON,TMR0IF
;If echoUs < STOP_US Then
	banksel	ECHOUS
	movf	ECHOUS,W
	movwf	SysWORDTempA
	movf	ECHOUS_H,W
	movwf	SysWORDTempA_H
	movlw	136
	movwf	SysWORDTempB
	movlw	4
	movwf	SysWORDTempB_H
	call	SYSCOMPLESSTHAN16
	btfss	SysByteTempX,0
	goto	ELSE2_1
;leftDuty  = 0                 ' Subsumption obstacle stop
	clrf	LEFTDUTY
	clrf	LEFTDUTY_H
;rightDuty = 0
	clrf	RIGHTDUTY
	clrf	RIGHTDUTY_H
;iAccum    = 0
	clrf	IACCUM
	clrf	IACCUM_H
;Else
	goto	ENDIF2
ELSE2_1
;adcVal = ReadAD10(AN2)
	movlw	2
	movwf	ADREADPORT
	call	FN_READAD108
	movf	SYSREADAD10WORD,W
	movwf	ADCVAL
	movf	SYSREADAD10WORD_H,W
	movwf	ADCVAL_H
;err = adcVal
	movf	ADCVAL,W
	movwf	ERR
	movf	ADCVAL_H,W
	movwf	ERR_H
;err = err - 512
	movlw	0
	subwf	ERR,F
	movlw	2
	subwfb	ERR_H,F
;If err > -DEADBAND And err < DEADBAND Then err = 0
	movf	ERR,W
	movwf	SysINTEGERTempB
	movf	ERR_H,W
	movwf	SysINTEGERTempB_H
	movlw	240
	movwf	SysINTEGERTempA
	movlw	255
	movwf	SysINTEGERTempA_H
	call	SYSCOMPLESSTHANINT
	movf	SysByteTempX,W
	movwf	SysTemp1
	movf	ERR,W
	movwf	SysINTEGERTempA
	movf	ERR_H,W
	movwf	SysINTEGERTempA_H
	movlw	16
	movwf	SysINTEGERTempB
	clrf	SysINTEGERTempB_H
	call	SYSCOMPLESSTHANINT
	movf	SysTemp1,W
	andwf	SysByteTempX,W
	movwf	SysTemp2
	btfss	SysTemp2,0
	goto	ENDIF3
;If err > -DEADBAND And err < DEADBAND Then err = 0
	clrf	ERR
	clrf	ERR_H
;If err > -DEADBAND And err < DEADBAND Then err = 0
ENDIF3
;pTerm = err / 2
	movf	ERR,W
	movwf	SysINTEGERTempA
	movf	ERR_H,W
	movwf	SysINTEGERTempA_H
	movlw	2
	movwf	SysINTEGERTempB
	clrf	SysINTEGERTempB_H
	call	SYSDIVSUBINT
	movf	SysINTEGERTempA,W
	movwf	PTERM
	movf	SysINTEGERTempA_H,W
	movwf	PTERM_H
;iAccum = iAccum + err
	movf	ERR,W
	addwf	IACCUM,F
	movf	ERR_H,W
	addwfc	IACCUM_H,F
;If iAccum > I_LIMIT Then iAccum = I_LIMIT
	movf	IACCUM,W
	movwf	SysINTEGERTempB
	movf	IACCUM_H,W
	movwf	SysINTEGERTempB_H
	clrf	SysINTEGERTempA
	movlw	16
	movwf	SysINTEGERTempA_H
	call	SYSCOMPLESSTHANINT
	btfss	SysByteTempX,0
	goto	ENDIF4
;If iAccum > I_LIMIT Then iAccum = I_LIMIT
	clrf	IACCUM
	movlw	16
	movwf	IACCUM_H
;If iAccum > I_LIMIT Then iAccum = I_LIMIT
ENDIF4
;If iAccum < -I_LIMIT Then iAccum = -I_LIMIT
	movf	IACCUM,W
	movwf	SysINTEGERTempA
	movf	IACCUM_H,W
	movwf	SysINTEGERTempA_H
	clrf	SysINTEGERTempB
	movlw	240
	movwf	SysINTEGERTempB_H
	call	SYSCOMPLESSTHANINT
	btfss	SysByteTempX,0
	goto	ENDIF5
;If iAccum < -I_LIMIT Then iAccum = -I_LIMIT
	clrf	IACCUM
	movlw	240
	movwf	IACCUM_H
;If iAccum < -I_LIMIT Then iAccum = -I_LIMIT
ENDIF5
;iTerm = iAccum / 32
	movf	IACCUM,W
	movwf	SysINTEGERTempA
	movf	IACCUM_H,W
	movwf	SysINTEGERTempA_H
	movlw	32
	movwf	SysINTEGERTempB
	clrf	SysINTEGERTempB_H
	call	SYSDIVSUBINT
	movf	SysINTEGERTempA,W
	movwf	ITERM
	movf	SysINTEGERTempA_H,W
	movwf	ITERM_H
;dTerm = (err - prevErr) * 2
	movf	PREVERR,W
	subwf	ERR,W
	movwf	SysTemp1
	movf	PREVERR_H,W
	subwfb	ERR_H,W
	movwf	SysTemp1_H
	movf	SysTemp1,W
	movwf	SysINTEGERTempA
	movf	SysTemp1_H,W
	movwf	SysINTEGERTempA_H
	movlw	2
	movwf	SysINTEGERTempB
	clrf	SysINTEGERTempB_H
	call	SYSMULTSUBINT
	movf	SysINTEGERTempX,W
	movwf	DTERM
	movf	SysINTEGERTempX_H,W
	movwf	DTERM_H
;deltaU = pTerm + iTerm + dTerm
	movf	ITERM,W
	addwf	PTERM,W
	movwf	SysTemp1
	movf	ITERM_H,W
	addwfc	PTERM_H,W
	movwf	SysTemp1_H
	movf	DTERM,W
	addwf	SysTemp1,W
	movwf	DELTAU
	movf	DTERM_H,W
	addwfc	SysTemp1_H,W
	movwf	DELTAU_H
;prevErr = err
	movf	ERR,W
	movwf	PREVERR
	movf	ERR_H,W
	movwf	PREVERR_H
;leftDuty  = BASE_DUTY - deltaU
	movf	DELTAU,W
	sublw	32
	movwf	LEFTDUTY
	movlw	3
	movwf	SysTemp2
	movf	DELTAU_H,W
	subwfb	SysTemp2,W
	movwf	LEFTDUTY_H
;rightDuty = BASE_DUTY + deltaU
	movlw	32
	addwf	DELTAU,W
	movwf	RIGHTDUTY
	movlw	3
	addwfc	DELTAU_H,W
	movwf	RIGHTDUTY_H
;If leftDuty < 0 Then leftDuty = 0
	movf	LEFTDUTY,W
	movwf	SysINTEGERTempA
	movf	LEFTDUTY_H,W
	movwf	SysINTEGERTempA_H
	clrf	SysINTEGERTempB
	clrf	SysINTEGERTempB_H
	call	SYSCOMPLESSTHANINT
	btfss	SysByteTempX,0
	goto	ENDIF6
;If leftDuty < 0 Then leftDuty = 0
	clrf	LEFTDUTY
	clrf	LEFTDUTY_H
;If leftDuty < 0 Then leftDuty = 0
ENDIF6
;If leftDuty > MAX_DUTY Then leftDuty = MAX_DUTY
	movf	LEFTDUTY,W
	movwf	SysINTEGERTempB
	movf	LEFTDUTY_H,W
	movwf	SysINTEGERTempB_H
	movlw	64
	movwf	SysINTEGERTempA
	movlw	6
	movwf	SysINTEGERTempA_H
	call	SYSCOMPLESSTHANINT
	btfss	SysByteTempX,0
	goto	ENDIF7
;If leftDuty > MAX_DUTY Then leftDuty = MAX_DUTY
	movlw	64
	movwf	LEFTDUTY
	movlw	6
	movwf	LEFTDUTY_H
;If leftDuty > MAX_DUTY Then leftDuty = MAX_DUTY
ENDIF7
;If rightDuty < 0 Then rightDuty = 0
	movf	RIGHTDUTY,W
	movwf	SysINTEGERTempA
	movf	RIGHTDUTY_H,W
	movwf	SysINTEGERTempA_H
	clrf	SysINTEGERTempB
	clrf	SysINTEGERTempB_H
	call	SYSCOMPLESSTHANINT
	btfss	SysByteTempX,0
	goto	ENDIF8
;If rightDuty < 0 Then rightDuty = 0
	clrf	RIGHTDUTY
	clrf	RIGHTDUTY_H
;If rightDuty < 0 Then rightDuty = 0
ENDIF8
;If rightDuty > MAX_DUTY Then rightDuty = MAX_DUTY
	movf	RIGHTDUTY,W
	movwf	SysINTEGERTempB
	movf	RIGHTDUTY_H,W
	movwf	SysINTEGERTempB_H
	movlw	64
	movwf	SysINTEGERTempA
	movlw	6
	movwf	SysINTEGERTempA_H
	call	SYSCOMPLESSTHANINT
	btfss	SysByteTempX,0
	goto	ENDIF9
;If rightDuty > MAX_DUTY Then rightDuty = MAX_DUTY
	movlw	64
	movwf	RIGHTDUTY
	movlw	6
	movwf	RIGHTDUTY_H
;If rightDuty > MAX_DUTY Then rightDuty = MAX_DUTY
ENDIF9
;End If
ENDIF2
;PWM2DCH = leftDuty_H  : PWM2DCL = leftDuty
	movf	LEFTDUTY_H,W
	banksel	PWM2DCH
	movwf	PWM2DCH
;PWM2DCH = leftDuty_H  : PWM2DCL = leftDuty
	banksel	LEFTDUTY
	movf	LEFTDUTY,W
	banksel	PWM2DCL
	movwf	PWM2DCL
;PWM1DCH = rightDuty_H : PWM1DCL = rightDuty
	banksel	RIGHTDUTY_H
	movf	RIGHTDUTY_H,W
	banksel	PWM1DCH
	movwf	PWM1DCH
;PWM1DCH = rightDuty_H : PWM1DCL = rightDuty
	banksel	RIGHTDUTY
	movf	RIGHTDUTY,W
	banksel	PWM1DCL
	movwf	PWM1DCL
;PWMLD   = 0x03
	movlw	3
	movwf	PWMLD
;End If
ENDIF1
;Loop
	goto	SysDoLoop_S1
SysDoLoop_E1
BASPROGRAMEND
	sleep
	goto	BASPROGRAMEND

;********************************************************************************

Delay_10US
D10US_START
	movlw	25
	movwf	DELAYTEMP
DelayUS0
	decfsz	DELAYTEMP,F
	goto	DelayUS0
	nop
	decfsz	SysWaitTemp10US, F
	goto	D10US_START
	return

;********************************************************************************

;Source: system.h (211)
INITSYS
;Handle chips with only 2 IRCF bits (IRCF1, IRCF0) like 16F720/721 and its LF siblings
;16F72x has 500kHz INTOSC with 32x PLL option and postscaler (÷1,2,4,8)
;ChipSubFamily 15001 (16F152xx) has OSCCON with NOSC/NDIV bits but no IRCF bits,
;so it must be handled outside the IRCF based type 103 section
;Type 103: Chips without SPLLEN, IRCF3, but must have at least IRCF2 (exclude 2-bit IRCF chips)
;OSCCON type is 105 'Bit(SPLLEN) Or Bit(IRCF3) And NoBit(INTSRC) and ifdef Bit(IRCF3)
;equates to OSCCON = OSCCON AND b'10000111' & OSCCON = OSCCON OR b'11110000'
;= 32Mhz
;Set IRCF3 On
	banksel	OSCCON
	bsf	OSCCON,IRCF3
;Set IRCF2 On
	bsf	OSCCON,IRCF2
;Set IRCF1 On
	bsf	OSCCON,IRCF1
;Set IRCF0 Off
	bcf	OSCCON,IRCF0
;Set SPLLEN On
	bsf	OSCCON,SPLLEN
;_Complete_the_chip_setup_of_BSR_ADCs_ANSEL_and_other_key_setup_registers_or_register_bits
;Ensure all ports are set for digital I/O and, turn off A/D
;SET ADFM OFF
	bcf	ADCON1,ADFM
;Switch off A/D Var(ADCON0)
;SET ADCON0.ADON OFF
	bcf	ADCON0,ADON
;ANSELA = 0
	banksel	ANSELA
	clrf	ANSELA
;Set comparator register bits for many MCUs with register CM2CON0
;C1ON = 0
	banksel	CM1CON0
	bcf	CM1CON0,C1ON
;Turn off all ports
;GPIO = 0
	banksel	PORTA
	clrf	PORTA
;PORTA = 0
	clrf	PORTA
;ClearRAM
;Macro Source: system.h (1838)
;No code. User has not included <clearram.h>
	return

;********************************************************************************

;Overloaded signature: BYTE:BYTE:, Source: timer.h (1622)
INITTIMER0200
;Dim TMR0_TMP as Byte
;Some PICS (18F+) Use T0CON for timer0 Control
;ALL OTHER PICS USE OPTION_REG for timer0 control
;Sub modified to set all TMR Control bits at once
;* TMRPres, TMRSource & TMRPost now shared *
;if TMRPRes > 7 then TMRPRes = 0 'failsafe
	movf	TMRPRES,W
	sublw	7
	btfss	STATUS, C
;if TMRPRes > 7 then TMRPRes = 0 'failsafe
	clrf	TMRPRES
;if TMRPRes > 7 then TMRPRes = 0 'failsafe
;If Timer0 is 16-bit capable
;Re-Use TMRPres as T0CON Temp_register
;Keep T0CON 7:6 and write bits 2:0 from TMRPres
;Bits 5,4 & 3 will be cleared!
;TMRPres = (OPTION_REG AND 192) OR TMRPres
	movlw	192
	banksel	OPTION_REG
	andwf	OPTION_REG,W
	banksel	SYSTEMP2
	movwf	SysTemp2
	iorwf	TMRPRES,F
;IF TMRSource = EXT then
	movlw	2
	subwf	TMRSOURCE,W
	btfss	STATUS, Z
	goto	ELSE18_1
;Set TMRPres.5 ON   'EXT
	bsf	TMRPRES,5
;ELSE
	goto	ENDIF18
ELSE18_1
;Set TMRPres.5 OFF  'OSC
	bcf	TMRPRES,5
;END IF
ENDIF18
;Now Write the OPTION_REG
;OPTION_REG = TMRPres
	movf	TMRPRES,W
	banksel	OPTION_REG
	movwf	OPTION_REG
;Added For baseline Chips with write only option_reg
;If Timer0 is 16-bit capable
	banksel	STATUS
	return

;********************************************************************************

;Overloaded signature: BYTE:, Source: a-d.h (2624)
FN_READAD108
;Always RIGHT justified
;SET ADFM ON
	banksel	ADCON1
	bsf	ADCON1,ADFM
;Do conversion
;LLReadAD 0
;Macro Source: a-d.h (669)
;Handle devices with no ANSEL0 AND no ANSEL
;Code for devices with ANSELA/ANSELB/ANSELE registers
;Select Case ADReadPort ' #IFDEF Var(ANSELA). ANSELA exists @DebugADC_H
;#ifNdef Bit(CHS5)
;Case 0: Set ANSELA.0 On
SysSelect1Case1
	banksel	ADREADPORT
	movf	ADREADPORT,F
	btfss	STATUS, Z
	goto	SysSelect1Case2
;Case 0: Set ANSELA.0 On
	banksel	ANSELA
	bsf	ANSELA,0
;Case 1: Set ANSELA.1 On
	goto	SysSelectEnd1
SysSelect1Case2
	decf	ADREADPORT,W
	btfss	STATUS, Z
	goto	SysSelect1Case3
;Case 1: Set ANSELA.1 On
	banksel	ANSELA
	bsf	ANSELA,1
;Case 2: Set ANSELA.2 On
	goto	SysSelectEnd1
SysSelect1Case3
	movlw	2
	subwf	ADREADPORT,W
	btfss	STATUS, Z
	goto	SysSelect1Case4
;Case 2: Set ANSELA.2 On
	banksel	ANSELA
	bsf	ANSELA,2
;Case 3: Set ANSELA.4 On
	goto	SysSelectEnd1
SysSelect1Case4
	movlw	3
	subwf	ADREADPORT,W
	btfss	STATUS, Z
	goto	SysSelect1Case5
;Case 3: Set ANSELA.4 On
	banksel	ANSELA
	bsf	ANSELA,4
;Case 4: Set ANSELA.5 On
	goto	SysSelectEnd1
SysSelect1Case5
	movlw	4
	subwf	ADREADPORT,W
	btfss	STATUS, Z
	goto	SysSelectEnd1
;Case 4: Set ANSELA.5 On
	banksel	ANSELA
	bsf	ANSELA,5
;End Select  'End Select #1
SysSelectEnd1
;SET ADCS2 OFF
	banksel	ADCON1
	bcf	ADCON1,ADCS2
;SET ADCS1 OFF
	bcf	ADCON1,ADCS1
;SET ADCS0 ON
	bsf	ADCON1,ADCS0
;Choose port
;SET CHS0 OFF
	bcf	ADCON0,CHS0
;SET CHS1 OFF
	bcf	ADCON0,CHS1
;SET CHS2 OFF
	bcf	ADCON0,CHS2
;SET CHS3 OFF
	bcf	ADCON0,CHS3
;SET CHS4 OFF
	bcf	ADCON0,CHS4
;IF ADReadPort.0 On Then Set CHS0 On
	banksel	ADREADPORT
	btfss	ADREADPORT,0
	goto	ENDIF10
;IF ADReadPort.0 On Then Set CHS0 On
	banksel	ADCON0
	bsf	ADCON0,CHS0
;IF ADReadPort.0 On Then Set CHS0 On
ENDIF10
;IF ADReadPort.1 On Then Set CHS1 On
	banksel	ADREADPORT
	btfss	ADREADPORT,1
	goto	ENDIF11
;IF ADReadPort.1 On Then Set CHS1 On
	banksel	ADCON0
	bsf	ADCON0,CHS1
;IF ADReadPort.1 On Then Set CHS1 On
ENDIF11
;IF ADReadPort.2 On Then Set CHS2 On
	banksel	ADREADPORT
	btfss	ADREADPORT,2
	goto	ENDIF12
;IF ADReadPort.2 On Then Set CHS2 On
	banksel	ADCON0
	bsf	ADCON0,CHS2
;IF ADReadPort.2 On Then Set CHS2 On
ENDIF12
;If ADReadPort.3 On Then Set CHS3 On
	banksel	ADREADPORT
	btfss	ADREADPORT,3
	goto	ENDIF13
;If ADReadPort.3 On Then Set CHS3 On
	banksel	ADCON0
	bsf	ADCON0,CHS3
;If ADReadPort.3 On Then Set CHS3 On
ENDIF13
;If ADReadPort.4 On Then Set CHS4 On
	banksel	ADREADPORT
	btfss	ADREADPORT,4
	goto	ENDIF14
;If ADReadPort.4 On Then Set CHS4 On
	banksel	ADCON0
	bsf	ADCON0,CHS4
;If ADReadPort.4 On Then Set CHS4 On
ENDIF14
;Enable AD Operations
;SET ADON ON
	banksel	ADCON0
	bsf	ADCON0,ADON
;Acquisition Delay
;Wait AD_Delay
	movlw	2
	movwf	SysWaitTemp10US
	banksel	STATUS
	call	Delay_10US
;Read A/D @1
;SET GO_NOT_DONE ON
	banksel	ADCON0
	bsf	ADCON0,GO_NOT_DONE
;nop
	nop
;Wait While GO_NOT_DONE ON
SysWaitLoop1
	btfsc	ADCON0,GO_NOT_DONE
	goto	SysWaitLoop1
;Switch off A/D
;SET ADCON0.ADON OFF
	bcf	ADCON0,ADON
;ANSELA = 0
	banksel	ANSELA
	clrf	ANSELA
;Write output
;ReadAD10 = ADRESL
	banksel	ADRESL
	movf	ADRESL,W
	banksel	READAD10
	movwf	READAD10
	clrf	READAD10_H
;ReadAD10_H = ADRESH
	banksel	ADRESH
	movf	ADRESH,W
	banksel	READAD10_H
	movwf	READAD10_H
;Put A/D format back to normal
;SET ADFM OFF
	banksel	ADCON1
	bcf	ADCON1,ADFM
	banksel	STATUS
	return

;********************************************************************************

;Source: timer.h (887)
STARTTIMER
;IF TMRNumber = 1 then Set TMR1ON on
	decf	TMRNUMBER,W
	btfsc	STATUS, Z
;IF TMRNumber = 1 then Set TMR1ON on
	bsf	T1CON,TMR1ON
;IF TMRNumber = 1 then Set TMR1ON on
;IF TMRNumber = 2 then Set TMR2ON on
	movlw	2
	subwf	TMRNUMBER,W
	btfsc	STATUS, Z
;IF TMRNumber = 2 then Set TMR2ON on
	bsf	T2CON,TMR2ON
;IF TMRNumber = 2 then Set TMR2ON on
	return

;********************************************************************************

;Source: system.h (4437)
SYSCOMPEQUAL16
;dim SysWordTempA as word
;dim SysWordTempB as word
;dim SysByteTempX as byte
;clrf SysByteTempX
	clrf	SYSBYTETEMPX
;Test low, exit if false
;movf SysWordTempA, W
	movf	SYSWORDTEMPA, W
;subwf SysWordTempB, W
	subwf	SYSWORDTEMPB, W
;btfss STATUS, Z
	btfss	STATUS, Z
;return
	return
;Test high, exit if false
;movf SysWordTempA_H, W
	movf	SYSWORDTEMPA_H, W
;subwf SysWordTempB_H, W
	subwf	SYSWORDTEMPB_H, W
;btfss STATUS, Z
	btfss	STATUS, Z
;return
	return
;comf SysByteTempX,F
	comf	SYSBYTETEMPX,F
	return

;********************************************************************************

;Source: system.h (4831)
SYSCOMPLESSTHAN16
;dim SysWordTempA as word
;dim SysWordTempB as word
;dim SysByteTempX as byte
;clrf SysByteTempX
	clrf	SYSBYTETEMPX
;Test High, exit if more
;movf SysWordTempA_H,W
	movf	SYSWORDTEMPA_H,W
;subwf SysWordTempB_H,W
	subwf	SYSWORDTEMPB_H,W
;btfss STATUS,C
	btfss	STATUS,C
;return
	return
;Test high, exit true if less
;movf SysWordTempB_H,W
	movf	SYSWORDTEMPB_H,W
;subwf SysWordTempA_H,W
	subwf	SYSWORDTEMPA_H,W
;btfss STATUS,C
	btfss	STATUS,C
;goto SCLT16True
	goto	SCLT16TRUE
;Test Low, exit if more or equal
;movf SysWordTempB,W
	movf	SYSWORDTEMPB,W
;subwf SysWordTempA,W
	subwf	SYSWORDTEMPA,W
;btfsc STATUS,C
	btfsc	STATUS,C
;return
	return
SCLT16TRUE
;comf SysByteTempX,F
	comf	SYSBYTETEMPX,F
	return

;********************************************************************************

;Source: system.h (5273)
SYSCOMPLESSTHANINT
;Dim SysIntegerTempA, SysIntegerTempB, SysDivMultA as Integer
;Clear result
;SysByteTempX = 0
	clrf	SYSBYTETEMPX
;Compare sign bits
;-A
;If SysIntegerTempA.15 = On Then
	btfss	SYSINTEGERTEMPA_H,7
	goto	ELSE25_1
;-A, +B, return true
;If SysIntegerTempB.15 = Off Then
	btfsc	SYSINTEGERTEMPB_H,7
	goto	ENDIF26
;Set SysByteTempX to 255
;SysByteTempX = Not SysByteTempX
	comf	SYSBYTETEMPX,F
;Exit Sub
	return
;End If
ENDIF26
;-A, -B, negate both and swap
;SysDivMultA = -SysIntegerTempA
	comf	SYSINTEGERTEMPA,W
	movwf	SYSDIVMULTA
	comf	SYSINTEGERTEMPA_H,W
	movwf	SYSDIVMULTA_H
	incf	SYSDIVMULTA,F
	btfsc	STATUS,Z
	incf	SYSDIVMULTA_H,F
;SysIntegerTempA = -SysIntegerTempB
	comf	SYSINTEGERTEMPB,W
	movwf	SYSINTEGERTEMPA
	comf	SYSINTEGERTEMPB_H,W
	movwf	SYSINTEGERTEMPA_H
	incf	SYSINTEGERTEMPA,F
	btfsc	STATUS,Z
	incf	SYSINTEGERTEMPA_H,F
;SysIntegerTempB = SysDivMultA
	movf	SYSDIVMULTA,W
	movwf	SYSINTEGERTEMPB
	movf	SYSDIVMULTA_H,W
	movwf	SYSINTEGERTEMPB_H
;+A
;Else
	goto	ENDIF25
ELSE25_1
;+A, -B, return false
;If SysIntegerTempB.15 = On Then
	btfsc	SYSINTEGERTEMPB_H,7
;Exit Sub
	return
;End If
;End If
ENDIF25
;Test High, exit if more
;movf SysIntegerTempA_H,W
	movf	SYSINTEGERTEMPA_H,W
;subwf SysIntegerTempB_H,W
	subwf	SYSINTEGERTEMPB_H,W
;btfss STATUS,C
	btfss	STATUS,C
;return
	return
;Test high, exit true if less
;movf SysIntegerTempB_H,W
	movf	SYSINTEGERTEMPB_H,W
;subwf SysIntegerTempA_H,W
	subwf	SYSINTEGERTEMPA_H,W
;btfss STATUS,C
	btfss	STATUS,C
;goto SCLTIntTrue
	goto	SCLTINTTRUE
;Test Low, exit if more or equal
;movf SysIntegerTempB,W
	movf	SYSINTEGERTEMPB,W
;subwf SysIntegerTempA,W
	subwf	SYSINTEGERTEMPA,W
;btfsc STATUS,C
	btfsc	STATUS,C
;return
	return
SCLTINTTRUE
;comf SysByteTempX,F
	comf	SYSBYTETEMPX,F
	return

;********************************************************************************

;Source: system.h (3805)
SYSDIVSUB16
;dim SysWordTempA as word
;dim SysWordTempB as word
;dim SysWordTempX as word
;dim SysDivMultA as word
;dim SysDivMultB as word
;dim SysDivMultX as word
;SysDivMultA = SysWordTempA
	movf	SYSWORDTEMPA,W
	movwf	SYSDIVMULTA
	movf	SYSWORDTEMPA_H,W
	movwf	SYSDIVMULTA_H
;SysDivMultB = SysWordTempB
	movf	SYSWORDTEMPB,W
	movwf	SYSDIVMULTB
	movf	SYSWORDTEMPB_H,W
	movwf	SYSDIVMULTB_H
;SysDivMultX = 0
	clrf	SYSDIVMULTX
	clrf	SYSDIVMULTX_H
;Avoid division by zero
;if SysDivMultB = 0 then
	movf	SYSDIVMULTB,W
	movwf	SysWORDTempA
	movf	SYSDIVMULTB_H,W
	movwf	SysWORDTempA_H
	clrf	SysWORDTempB
	clrf	SysWORDTempB_H
	call	SYSCOMPEQUAL16
	btfss	SysByteTempX,0
	goto	ENDIF30
;SysWordTempA = 0
	clrf	SYSWORDTEMPA
	clrf	SYSWORDTEMPA_H
;exit sub
	return
;end if
ENDIF30
;Main calc routine
;SysDivLoop = 16
	movlw	16
	movwf	SYSDIVLOOP
SYSDIV16START
;set C off
	bcf	STATUS,C
;Rotate SysDivMultA Left
	rlf	SYSDIVMULTA,F
	rlf	SYSDIVMULTA_H,F
;Rotate SysDivMultX Left
	rlf	SYSDIVMULTX,F
	rlf	SYSDIVMULTX_H,F
;SysDivMultX = SysDivMultX - SysDivMultB
	movf	SYSDIVMULTB,W
	subwf	SYSDIVMULTX,F
	movf	SYSDIVMULTB_H,W
	subwfb	SYSDIVMULTX_H,F
;Set SysDivMultA.0 On
	bsf	SYSDIVMULTA,0
;If C Off Then
	btfsc	STATUS,C
	goto	ENDIF31
;Set SysDivMultA.0 Off
	bcf	SYSDIVMULTA,0
;SysDivMultX = SysDivMultX + SysDivMultB
	movf	SYSDIVMULTB,W
	addwf	SYSDIVMULTX,F
	movf	SYSDIVMULTB_H,W
	addwfc	SYSDIVMULTX_H,F
;End If
ENDIF31
;decfsz SysDivLoop, F
	decfsz	SYSDIVLOOP, F
;goto SysDiv16Start
	goto	SYSDIV16START
;SysWordTempA = SysDivMultA
	movf	SYSDIVMULTA,W
	movwf	SYSWORDTEMPA
	movf	SYSDIVMULTA_H,W
	movwf	SYSWORDTEMPA_H
;SysWordTempX = SysDivMultX
	movf	SYSDIVMULTX,W
	movwf	SYSWORDTEMPX
	movf	SYSDIVMULTX_H,W
	movwf	SYSWORDTEMPX_H
	return

;********************************************************************************

;Source: system.h (3859)
SYSDIVSUBINT
;Dim SysIntegerTempA, SysIntegerTempB, SysIntegerTempX As Integer
;Dim SysSignByte As Byte
;Make both inputs positive, decide output type
;SysSignByte = SysIntegerTempA_H xor SysIntegerTempB_H
	movf	SYSINTEGERTEMPA_H,W
	xorwf	SYSINTEGERTEMPB_H,W
	movwf	SYSSIGNBYTE
;If SysIntegerTempA.15 Then SysIntegerTempA = -SysIntegerTempA
	btfss	SYSINTEGERTEMPA_H,7
	goto	ENDIF22
;If SysIntegerTempA.15 Then SysIntegerTempA = -SysIntegerTempA
	comf	SYSINTEGERTEMPA,F
	comf	SYSINTEGERTEMPA_H,F
	incf	SYSINTEGERTEMPA,F
	btfsc	STATUS,Z
	incf	SYSINTEGERTEMPA_H,F
;If SysIntegerTempA.15 Then SysIntegerTempA = -SysIntegerTempA
ENDIF22
;If SysIntegerTempB.15 Then SysIntegerTempB = -SysIntegerTempB
	btfss	SYSINTEGERTEMPB_H,7
	goto	ENDIF23
;If SysIntegerTempB.15 Then SysIntegerTempB = -SysIntegerTempB
	comf	SYSINTEGERTEMPB,F
	comf	SYSINTEGERTEMPB_H,F
	incf	SYSINTEGERTEMPB,F
	btfsc	STATUS,Z
	incf	SYSINTEGERTEMPB_H,F
;If SysIntegerTempB.15 Then SysIntegerTempB = -SysIntegerTempB
ENDIF23
;Call word divide routine
;SysDivSub16
	call	SYSDIVSUB16
;Negate result if necessary
;If SysSignByte.7 Then
	btfss	SYSSIGNBYTE,7
	goto	ENDIF24
;SysIntegerTempA = -SysIntegerTempA
	comf	SYSINTEGERTEMPA,F
	comf	SYSINTEGERTEMPA_H,F
	incf	SYSINTEGERTEMPA,F
	btfsc	STATUS,Z
	incf	SYSINTEGERTEMPA_H,F
;SysIntegerTempX = -SysIntegerTempX
	comf	SYSINTEGERTEMPX,F
	comf	SYSINTEGERTEMPX_H,F
	incf	SYSINTEGERTEMPX,F
	btfsc	STATUS,Z
	incf	SYSINTEGERTEMPX_H,F
;End If
ENDIF24
	return

;********************************************************************************

;Source: system.h (3271)
SYSMULTSUB16
;dim SysWordTempA as word
;dim SysWordTempB as word
;dim SysWordTempX as word
;dim SysDivMultA as word
;dim SysDivMultB as word
;dim SysDivMultX as word
;SysDivMultA = SysWordTempA
	movf	SYSWORDTEMPA,W
	movwf	SYSDIVMULTA
	movf	SYSWORDTEMPA_H,W
	movwf	SYSDIVMULTA_H
;SysDivMultB = SysWordTempB
	movf	SYSWORDTEMPB,W
	movwf	SYSDIVMULTB
	movf	SYSWORDTEMPB_H,W
	movwf	SYSDIVMULTB_H
;SysDivMultX = 0
	clrf	SYSDIVMULTX
	clrf	SYSDIVMULTX_H
MUL16LOOP
;IF SysDivMultB.0 ON then SysDivMultX += SysDivMultA
	btfss	SYSDIVMULTB,0
	goto	ENDIF28
;IF SysDivMultB.0 ON then SysDivMultX += SysDivMultA
	movf	SYSDIVMULTA,W
	addwf	SYSDIVMULTX,F
	movf	SYSDIVMULTA_H,W
	addwfc	SYSDIVMULTX_H,F
;IF SysDivMultB.0 ON then SysDivMultX += SysDivMultA
ENDIF28
;set STATUS.C OFF
	bcf	STATUS,C
;rotate SysDivMultB right
	rrf	SYSDIVMULTB_H,F
	rrf	SYSDIVMULTB,F
;set STATUS.C off
	bcf	STATUS,C
;rotate SysDivMultA left
	rlf	SYSDIVMULTA,F
	rlf	SYSDIVMULTA_H,F
;if SysDivMultB > 0 then goto MUL16LOOP
	movf	SYSDIVMULTB,W
	movwf	SysWORDTempB
	movf	SYSDIVMULTB_H,W
	movwf	SysWORDTempB_H
	clrf	SysWORDTempA
	clrf	SysWORDTempA_H
	call	SYSCOMPLESSTHAN16
	btfsc	SysByteTempX,0
;if SysDivMultB > 0 then goto MUL16LOOP
	goto	MUL16LOOP
;if SysDivMultB > 0 then goto MUL16LOOP
;SysWordTempX = SysDivMultX
	movf	SYSDIVMULTX,W
	movwf	SYSWORDTEMPX
	movf	SYSDIVMULTX_H,W
	movwf	SYSWORDTEMPX_H
	return

;********************************************************************************

;Source: system.h (3369)
SYSMULTSUBINT
;Dim SysIntegerTempA, SysIntegerTempB, SysIntegerTempX As Integer
;Dim SysSignByte As Byte
;Make both inputs positive, decide output type
;SysSignByte = SysIntegerTempA_H xor SysIntegerTempB_H
	movf	SYSINTEGERTEMPA_H,W
	xorwf	SYSINTEGERTEMPB_H,W
	movwf	SYSSIGNBYTE
;if SysIntegerTempA.15 then SysIntegerTempA = -SysIntegerTempA
	btfss	SYSINTEGERTEMPA_H,7
	goto	ENDIF19
;if SysIntegerTempA.15 then SysIntegerTempA = -SysIntegerTempA
	comf	SYSINTEGERTEMPA,F
	comf	SYSINTEGERTEMPA_H,F
	incf	SYSINTEGERTEMPA,F
	btfsc	STATUS,Z
	incf	SYSINTEGERTEMPA_H,F
;if SysIntegerTempA.15 then SysIntegerTempA = -SysIntegerTempA
ENDIF19
;if SysIntegerTempB.15 then SysIntegerTempB = -SysIntegerTempB
	btfss	SYSINTEGERTEMPB_H,7
	goto	ENDIF20
;if SysIntegerTempB.15 then SysIntegerTempB = -SysIntegerTempB
	comf	SYSINTEGERTEMPB,F
	comf	SYSINTEGERTEMPB_H,F
	incf	SYSINTEGERTEMPB,F
	btfsc	STATUS,Z
	incf	SYSINTEGERTEMPB_H,F
;if SysIntegerTempB.15 then SysIntegerTempB = -SysIntegerTempB
ENDIF20
;Call word multiply routine
;SysMultSub16
	call	SYSMULTSUB16
;Negate result if necessary
;if SysSignByte.7 then SysIntegerTempX = -SysIntegerTempX
	btfss	SYSSIGNBYTE,7
	goto	ENDIF21
;if SysSignByte.7 then SysIntegerTempX = -SysIntegerTempX
	comf	SYSINTEGERTEMPX,F
	comf	SYSINTEGERTEMPX_H,F
	incf	SYSINTEGERTEMPX,F
	btfsc	STATUS,Z
	incf	SYSINTEGERTEMPX_H,F
;if SysSignByte.7 then SysIntegerTempX = -SysIntegerTempX
ENDIF21
	return

;********************************************************************************


 END
