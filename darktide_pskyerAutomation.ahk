; Darktide Pskyer Automation
; This script automates the repetitive actions performed often while playing Pskyer class in darktide.
; It has two modes, inferno stave mode and regular stave mode
; 
; Both modes have auto quell primary fire bind, tuned for the fire rate of the stave.
; Both modes have a sustained fire mode. The inferno stave version uses sprint canceling to increase the stave's primary rate of fire via animation canceling tech currently in the game 

#SingleInstance
#Requires AutoHotkey v2.0
SendMode("Event")

StaveAutoPrimaryFire_Key := "F9"
StaveAutoQuellPrimaryFire_Key := "F8"

; Toggle between inferno stave mode and 'regular' stave mode.
SwitchMode_Key := "Delete"

; Used for a version of auto fire for inferno stave which minimizes forward movement.
InfernoSprintCancel_MinSpeed_Key := "Left"

; ======================
; HOTKEY SETUP
; ======================
