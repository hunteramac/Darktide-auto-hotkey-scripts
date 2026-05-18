#SingleInstance
#Requires AutoHotkey v2.0
SendMode("Event")

#SuspendExempt
Delete::Suspend
#SuspendExempt False

; must be moving forward
F9::
{
    while GetKeyState("F9", "P")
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
F8::
{
    while GetKeyState("F8", "P")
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