#SingleInstance
#Requires AutoHotkey v2.0
SendMode("Event")


; tech to try and normalize using chordclaw on button 3
$3::
{
    ; small press buffer (filters accidental taps)
    Sleep(40)

    Send("{Blind}{3 down}")
}

$3 up::
{
    ; small release buffer (prevents early cancel)
    Sleep(40)

    Send("{Blind}{3 up}")
}

; Chord claw tech to infintely use ability

F8::
{
    ; Hold combat ability (bound to 3)
    Send("{Blind}{3 down}")

    ; Give the game a moment to register the hold
    Sleep(5)

    ; Hold sprint 
    Send("{Blind}{/ down}") 
    Sleep(10)
    ; Release combat ability
    Send("{Blind}{3 up}")
    Send("{Blind}{/ up}")
}

F9::
{
    ; Hold combat ability (bound to 3)
    Send("{Blind}{3 down}")

    ; Give the game a moment to register the hold
    Sleep(200)

    ; Hold sprint 
    Send("{Blind}{/ down}") 
    Sleep(10)
    ; Release combat ability
    Send("{Blind}{3 up}")
    Send("{Blind}{/ up}")
}