#SingleInstance
#Requires AutoHotkey v2.0
SendMode("Event")

#SuspendExempt
Delete::Suspend
#SuspendExempt False

InfernoSprintCancel_FullSpeed_Key := "F9"
InfernoSprintCancel_MinSpeed_Key := "Left"
Inferno_PrimaryFireQuell_Key := "F8"

; ======================
; HOTKEY SETUP
; ======================

Hotkey(InfernoSprintCancel_FullSpeed_Key, InfernoSprintCancel_FullSpeed)
Hotkey(InfernoSprintCancel_MinSpeed_Key, InfernoSprintCancel_MinSpeed)
Hotkey(Inferno_PrimaryFireQuell_Key, Inferno_PrimaryFireQuell)

; ======================
; FUNCTIONS
; ======================

Inferno_PrimaryFireQuell(*)
{
    while GetKeyState(Inferno_PrimaryFireQuell_Key, "P")
    {  
        ; Hold Mouse Button 5 briefly
        Send("{XButton2 down}")
        Sleep(150)
        Send("{XButton2 up}")

        ; Delay before repeating while held
        Sleep(120)
        ; Left click
        Click

        ; Small delay
        Sleep(25)
    }
}

; must be moving forward
InfernoSprintCancel_FullSpeed(*)
{
    while GetKeyState(InfernoSprintCancel_FullSpeed_Key, "P")
    {
        ; Tap primary fire
        Click

        ; Tiny delay before sprint cancel
        Sleep(100)

        ; Tap sprint key (/)
        Send("/")

        ; Repeat speed
        Sleep(25)
    }
}

; minimal move bind
InfernoSprintCancel_MinSpeed(*)
{
    while GetKeyState(InfernoSprintCancel_MinSpeed_Key, "P")
    {
        ; Tap primary fire
        Click

        ; Tiny pause
        Sleep(90)

        ; BrieflyS tap forward movement key (P)
        Send("{p down}")
        Sleep(20)
        

        ; Tiny pause before sprint cancel
        Sleep(0)

        ; Tap sprint key (/)
        Send("/")
        Sleep(10)
        Send("{p up}")

        ; Repeat timing
        Sleep(0)
    }
}

; unfortunately this check seems to upset the timings, whatashame
; to immediately break a loop if key is lifted
HoldSleep(key, duration)
{
    elapsed := 0

    while (elapsed < duration)
    {
        if !GetKeyState(key, "P")
            return false

        Sleep(10)
        elapsed += 10
    }

    return true
}