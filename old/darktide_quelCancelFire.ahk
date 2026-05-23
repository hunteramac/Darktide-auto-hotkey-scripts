#SingleInstance
#Requires AutoHotkey v2.0
SendMode("Event")

#SuspendExempt
F10::Suspend(-1)
#SuspendExempt False

F8::
{
    while GetKeyState("F8", "P")
    {
        
        ; Hold Mouse Button 5 briefly
        Send("{XButton2 down}")
        Sleep(150)
        Send("{XButton2 up}")

        ; Delay before repeating while held
        Sleep(250)

        ; Left click
        Click

        ; Small delay
        Sleep(25)
    }
}

F9::
{
    while GetKeyState("F9", "P")
    {
        ; Left click
        Click

        Sleep(200)
    }
}