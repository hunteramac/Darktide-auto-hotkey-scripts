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
        Send("{3 down}")
        ChordHeld := true
    }
    else
    {
        ; put the claw away without triggering an attack
        SoundBeep(1000, 50) ; confirm trigger
        ChordHeld := false
        Send("{RButton}") ; cancel the chord claw hold
        Sleep(20)
        Send("{3 up}") ; now it's no longer held, release ability button
    }
}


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

ReleaseChord()
{
    global ChordHeld

    if (ChordHeld)
    {
        Send("{Blind}{3 up}")
        ChordHeld := false
    }
}


; ======================
; CANCEL CONDITIONS
; ======================

~RButton::
{
    ChordClawResetChord()
}

~LButton::
{
    ReleaseChord()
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