; 20201004 amend position to mouse location

F10::

CoordMode, mouse, Screen ; Coordinates are relative to the desktop (entire screen).
MouseGetPos, xpos_1, ypos_1, id_1, control_1

;~================================================================= row box one

new_y := ypos_1 - 30

nos1 = 0

loop,15
   {
    new_y += 44	;~Chi
 
    nos1 += 1
    
    Gui, %nos1%:Color, CC2EFA
    Gui, %nos1%: Margin , 0, 0
    Gui, %nos1%: font,s10 wbold, Arial
    Gui, %nos1%: Add, text, x2 y2 w20 h20 cblack +center, %A_Index%
    Gui, %nos1%: -Caption
    Gui, %nos1%: +AlwaysOnTop
    Gui, %nos1%: Show, x%xpos_1% y%new_y% w24 h24, %nos1%

    ; if (nos1 = 15)
    ;     {   
    ;     Gui, %nos1%:Color, black, black
    ;     Gui, %nos1%: Margin , 0, 0
    ;     Gui, %nos1%: font,s10 wbold, Arial
    ;     Gui, %nos1%: Add, Edit, x2 y2 w20 h20 caqua +center,
    ;     Gui, %nos1%: -Caption
    ;     Gui, %nos1%: +AlwaysOnTop
    ;     Gui, %nos1%: Show, x%xpos_1% y%new_y% w24 h24, %nos1%
    ;     }
   }

;~================================================================= row box two

new_y := ypos_1 - 30

nos3 = 15

loop,15
   {
    new_xx := xpos_1 + 70
    new_y += 44 		;~Chi
    
    nos3 += 1
    
    Gui, %nos3%:Color, 40ff00
    Gui, %nos3%: Margin , 0, 0
    Gui, %nos3%: font,s10 wbold, Arial
    Gui, %nos3%: Add,text, x2 y2 w20 h20 cblack +center, %A_Index%
    Gui, %nos3%: -Caption
    Gui, %nos3%: +AlwaysOnTop
    Gui, %nos3%: Show, x%new_xx% y%new_y% w24 h24, %nos3%

    
    ; if (nos3 = 30)
    ;     {   
    ;     Gui, %nos3%:Color, black, black
    ;     Gui, %nos3%: Margin , 0, 0
    ;     Gui, %nos3%: font,s10 wbold, Arial
    ;     Gui, %nos3%: Add, Edit, x2 y2 w20 h20 caqua +center, 
    ;     Gui, %nos3%: -Caption
    ;     Gui, %nos3%: +AlwaysOnTop
    ;     Gui, %nos3%: Show, x%new_xx% y%new_y% w24 h24, %nos3%
    ;     }
   }

return

;XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
;XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
;XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

RButton::Send,{Click,Right}
RButton & LButton::
;!LButton::


CoordMode, Mouse  ; Switch to screen/absolute coordinates.
MouseGetPos, EWD_MouseStartX, EWD_MouseStartY, EWD_MouseWin
WinGetPos, EWD_OriginalPosX, EWD_OriginalPosY,,, ahk_id %EWD_MouseWin%
WinGet, EWD_WinState, MinMax, ahk_id %EWD_MouseWin% 
if EWD_WinState = 0  ; Only if the window isn't maximized 
    SetTimer, EWD_WatchMouse, 10 ; Track the mouse as the user drags it.
return

EWD_WatchMouse:
GetKeyState, EWD_LButtonState, LButton, P
if EWD_LButtonState = U  ; Button has been released, so drag is complete.
{
    SetTimer, EWD_WatchMouse, off
    return
}
GetKeyState, EWD_EscapeState, Escape, P
if EWD_EscapeState = D  ; Escape has been pressed, so drag is Destroyled.
{
    SetTimer, EWD_WatchMouse, off
    WinMove, ahk_id %EWD_MouseWin%,, %EWD_OriginalPosX%, %EWD_OriginalPosY%
    return
}
; Otherwise, reposition the window to match the change in mouse coordinates
; caused by the user having dragged the mouse:
CoordMode, Mouse
MouseGetPos, EWD_MouseX, EWD_MouseY
WinGetPos, EWD_WinX, EWD_WinY,,, ahk_id %EWD_MouseWin%
SetWinDelay, -1   ; Makes the below move faster/smoother.
WinMove, ahk_id %EWD_MouseWin%,, EWD_WinX + EWD_MouseX - EWD_MouseStartX, EWD_WinY + EWD_MouseY - EWD_MouseStartY
EWD_MouseStartX := EWD_MouseX  ; Update for the next timer-call to this subroutine.
EWD_MouseStartY := EWD_MouseY
return


