#SingleInstance
#Requires AutoHotkey v2.0
SendMode("Event")

#SuspendExempt
F8::Suspend(-1)
#SuspendExempt False

Left::
{
    while GetKeyState("Left", "P")
    {
        ; Tap primary fire
        Click

        ; Tiny delay before sprint cancel
        Sleep(100)

        ; Tap sprint key (/)
        Send("/")

        ; Repeat speed
        Sleep(0)
    }
}

.::
{
    while GetKeyState(".", "P")
    {
        ; Tap primary fire
        Click

        ; Tiny pause
        Sleep(80)

        ; Briefly tap forward movement key (P)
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