#Requires AutoHotkey v2.0

.::
{
    ; Hold Mouse 5 and Right Mouse Button
    Send("{XButton2 down}")
    Send("{RButton down}")

    ; Loop while '.' is held
    while GetKeyState(".", "P")
    {
        Send("{Space}")
        Sleep(1)
    }

    ; Release when '.' is released
    Send("{XButton2 up}")
    Send("{RButton up}")
}