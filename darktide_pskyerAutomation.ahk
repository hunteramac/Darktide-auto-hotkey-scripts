; Darktide Pskyer Automation
; =========================
; This script automates the repetitive actions performed often while playing Pskyer class in darktide.
; It has two modes, inferno stave mode and regular stave mode
; 
; Both modes have auto quell primary fire bind, tuned for the fire rate of the stave.
; Both modes have a sustained fire mode. The inferno stave version uses sprint canceling to increase the stave's primary rate of fire via animation canceling tech currently in the game 

#SingleInstance
#Requires AutoHotkey v2.0
SendMode("Event")

; ======================
; KEYBINDS
; ======================

StaveAutoPrimaryFire_Key := "F9"
StaveAutoPrimaryFire_Key2 := "F8"
StaveAutoQuellPrimaryFire_Key := "F7"

InfernoSprintCancel_MinSpeed_Key := "Left"

SwitchMode_Key := "Delete"
SuspendScript_Key := "F10"

; ======================
; HOTKEY SETUP
; ======================

Hotkey(StaveAutoPrimaryFire_Key, StaveAutoPrimaryFire)
Hotkey(StaveAutoPrimaryFire_Key2, StaveAutoPrimaryFire)
Hotkey(StaveAutoQuellPrimaryFire_Key, StaveAutoQuellPrimaryFire)
Hotkey(InfernoSprintCancel_MinSpeed_Key, InfernoSprintCancel_MinSpeed)

Hotkey(SwitchMode_Key, ToggleMode)

#SuspendExempt
Hotkey(SuspendScript_Key, ToggleSuspend)
#SuspendExempt False

; ======================
; TIMINGS
; ======================

Regular_PrimaryFire_Delay := 200

Regular_QuellHold := 150
Regular_QuellLoop := 250

Inferno_QuellHold := 150
Inferno_QuellLoop := 120

Inferno_SprintCancel_Delay := 100
Inferno_SprintCancel_Repeat := 5

Inferno_MinMove_ForwardHold := 5


; ======================
; MODE
; ======================

MODE_REGULAR := 1
MODE_INFERNO := 2

; Default to most likely stave in use.
CurrentMode := MODE_INFERNO

; ======================
; MODE SWITCHING
; ======================

ToggleMode(*)
{
    global CurrentMode
    global MODE_REGULAR
    global MODE_INFERNO

    if (CurrentMode = MODE_REGULAR)
    {
        CurrentMode := MODE_INFERNO

        ; Inferno = two high beeps
        SoundBeep(1400, 100)
        Sleep(50)
        SoundBeep(1600, 100)

        TrayTip("Darktide Psyker Script", "INFERNO STAVE MODE", 1000)
    }
    else
    {
        CurrentMode := MODE_REGULAR

        ; Regular = one low beep
        SoundBeep(800, 200)

        TrayTip("Darktide Psyker Script", "REGULAR STAVE MODE", 1000)
    }
}

ToggleSuspend(*)
{
    Suspend(-1)
}


; ======================
; HOTKEY SETUP
; ======================

; ======================
; PRIMARY FIRE
; ======================

StaveAutoPrimaryFire(*)
{
    global CurrentMode
    global MODE_REGULAR
    global MODE_INFERNO

    global StaveAutoPrimaryFire_Key
    global StaveAutoPrimaryFire_Key2

    global Regular_PrimaryFire_Delay
    global Inferno_SprintCancel_Delay
    global Inferno_SprintCancel_Repeat

    while GetKeyState(StaveAutoPrimaryFire_Key, "P")
    || GetKeyState(StaveAutoPrimaryFire_Key2, "P")
    {
        if (CurrentMode = MODE_REGULAR)
        {
            ; ======================
            ; REGULAR STAVE
            ; ======================

            Click
            Sleep(Regular_PrimaryFire_Delay)
        }
        else
        {
            ; ======================
            ; INFERNO STAVE
            ; ======================

            Click

            Sleep(Inferno_SprintCancel_Delay)

            ; sprint cancel
            Send("{Blind}/")

            Sleep(Inferno_SprintCancel_Repeat)
        }
    }
}

; ======================
; AUTO QUELL
; ======================

StaveAutoQuellPrimaryFire(*)
{
    global CurrentMode
    global MODE_REGULAR
    global MODE_INFERNO

    global StaveAutoQuellPrimaryFire_Key

    global Regular_QuellHold
    global Regular_QuellLoop

    global Inferno_QuellHold
    global Inferno_QuellLoop

    while GetKeyState(StaveAutoQuellPrimaryFire_Key, "P")
    {
        ; quell
        Send("{Blind}{XButton2 down}")

        if (CurrentMode = MODE_REGULAR)
            Sleep(Regular_QuellHold)
        else
            Sleep(Inferno_QuellHold)

        Send("{Blind}{XButton2 up}")

        ; loop timing
        if (CurrentMode = MODE_REGULAR)
            Sleep(Regular_QuellLoop)
        else
            Sleep(Inferno_QuellLoop)

        ; primary fire
        Click

        Sleep(25)
    }
}

; ======================
; MIN MOVE INFERNO
; ======================

InfernoSprintCancel_MinSpeed(*)
{
    global CurrentMode
    global MODE_INFERNO

    global InfernoSprintCancel_MinSpeed_Key

    global Inferno_MinMove_ForwardHold

    ; only active in inferno mode
    if (CurrentMode != MODE_INFERNO)
        return

    while GetKeyState(InfernoSprintCancel_MinSpeed_Key, "P")
    {
        Click

        Sleep(70)

        Send("{Blind}{p down}")

        Sleep(Inferno_MinMove_ForwardHold)

        Send("{Blind}/")

        Sleep(5)

        Send("{Blind}{p up}")
    }
}