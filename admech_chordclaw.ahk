#SingleInstance
#Requires AutoHotkey v2.0
SendMode("Event")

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

; Make button 3 on side of razer naga trigger 'hold state' and release on second press



; ======================
; STATE
; ======================

ChordHeld := false

; ======================
; MAIN TOGGLE (3)
; ======================

$3::
{
    global ChordHeld

    if (!ChordHeld)
    {
        Send("{Blind}{3 down}")
        ChordHeld := true
    }
    else
    {
        Send("{Blind}{3 up}")
        ChordHeld := false
    }
}

; ======================
; FORCE RELEASE FUNCTION
; ======================

ChordClawResetChord()
{
    global ChordHeld

    if (ChordHeld)
    {
        ChordHeld := false
        Sleep(10)
        Send("{Blind}{3 up}")
    }
}

; ======================
; CANCEL CONDITIONS
; ======================

~RButton::
{
    ChordClawResetChord()
}

; keys 1–9 cancel
~1::ChordClawResetChord()
~2::ChordClawResetChord()
~4::ChordClawResetChord()
~5::ChordClawResetChord()
~6::ChordClawResetChord()
~7::ChordClawResetChord()
~8::ChordClawResetChord()
~9::ChordClawResetChord()