; FEAT {D} - Visiting Allies and Foreign Militaries AutoTyper
; F8 to start/resume typing
; F9 to pause/stop typing
; F10 to reset to beginning

#NoEnv
#SingleInstance Force
SendMode Input
SetWorkingDir %A_ScriptDir%

; Include the RankName file
#Include RankName.ahk

; Variables
typing := false
paused := false
currentLine := 1
typingDelay := 0
lineDelay := 6000
currentlyTyping := false
waitingToSend := false

; Training script lines
textLines := ["COLOR_CHANGE_GREEN"
            , "I will now be hosting FEAT {D} - Visiting Allies and Foreign Militaries."
            , "Please do not line up until instructed."
            , "This FEAT is for those ranked E5 and above."
            , "This FEAT will approximately take 10 minutes."
            , "If you do not have this FEAT, you are encouraged to attend."
            , "If you are E5+ and do not have D or ? in your FEAT stack, please line up in front of me now."
            , "FEAT_REQUEST_BREAK"
            , "Please head through the tele and wait for me in the FEAT hallway."
            , "RELOCATION_BREAK"
            , "COLOR_CHANGE_BLUE"
            , "Welcome to FEAT {D}, Visiting Allies, Foreign Militaries and Agencies."
            , "In this FEAT, you will learn the DOs and DON'Ts when visiting Allies,"
            , "Foreign Militaries & Agencies."
            , "Since this serves as an actual training, please do not talk unless asked."
            , "If I get disconnected at any point during this training please wait patiently inside this room."
            , "If I or my replacement does not come within 10 minutes head back to HQ."
            , "When responding to me please reply with \"Yes/No " . currentRank . ", " . myName . "\"."
            , "Do you have any questions before we dive in?"
            , "QUESTION_BREAK"
            , "OISA stands for Office of International Security Affairs."
            , "This office is responsible for the interaction and communication-"
            , "-between USDF and other militaries and agencies, whether allied, foreign, or enemy."
            , "Members of OISA can be identified wearing blue berets around the HQ-"
            , "-or via JISO/SISO in their mottos."
            , "Its policies govern all foreign personnel on USDF soil."
            , "If, at any time, you would like to see the list of current allied/neutral/enemy military-"
            , "-organization, you can utilize the stickies in the HQ, or visit Announcements >"
            , "External Announcements on the forums. You can also find the International Entry Permit there-"
            , "-which details who can enter our headquarters."
            , "Any questions about OISA's responsibilities and where to find ally information?"
            , "QUESTION_BREAK"
            , "Whenever we visit other militaries/agencies, we must always wear full uniform."
            , "This means clothing, motto and badge. When in uniform we maintain our organization bearing."
            , "To do less reflects badly on ourselves, our fellow personnel, our SecDef, and the whole of USDF."
            , "When in Foreign Headquarters, you must keep in mind the following points:"
            , "1. Enter the lobby and have a seat immediately. This shows respect in keeping the way clear."
            , "2. Always show politeness, respect, and courtesy just as how you show it in USDF."
            , "3. It is better to address all personnel by their RANK and NAME or Sir/Ma'am."
            , "4. Come to attention for their officers, following their policies."
            , "5. Keep the conversation light and positive. Refrain from any negative comments."
            , "6. Keep the visit short (no more than 15 minutes). Remember that you still have work in the HQ."
            , "When visiting a partnered organization, it is important that you:"
            , "– Wear their allied badge, if they require you to, otherwise you must wear your personnel ID badge."
            , "- After entering through their sentry or group gate, quickly move to a seat in the back row,"
            , "to avoid blocking personnel as they work."
            , "Any questions regarding these visiting protocols and uniform requirements?"
            , "QUESTION_BREAK"
            , "Often, members of other organizations will also visit USDF."
            , "They should always be treated with the same amount of respect as our own members!"
            , "Allied and recognized members are allowed entry into HQ and upon entry must go to R&R or AFK."
            , "These members must never be in the main work floor, unless on tour with a member of OISA,"
            , "or taking part in a game hosted by OPA."
            , "If at any point there is an issue with a visiting member, you should contact OISA,"
            , "There is also a Foreign Complaint Form located in the procedures section of the forum."
            , "If there are any behavioral issues from visiting members, this form should be used-"
            , "-and sent to the appropriate members."
            , "Disrespect towards other organizations or their members will not be tolerated."
            , "For more information on any above points, visit Regulation 6 on forums."
            , "Any questions about handling foreign visitors in our HQ or the complaint process?"
            , "QUESTION_BREAK"
            , "Enemy personnel aren't welcome in our HQ, in the same manner that we are not welcome in theirs."
            , "Always keep the following in mind:"
            , "1. All hands are prohibited from visiting enemy HQs and can be demoted or discharged if they do."
            , "2. VIP status or friendship with enemy personnel is no exception to this prohibition."
            , "3. If you are friends with enemy personnel, make arrangements to visit in a non-military room."
            , "4. OSD and the DIRSA are the only officers able to give permission and freely visit enemy HQ."
            , "If any organization is added to our enemy list, you will be notified via discord."
            , "Any final questions about enemy organization policies or visiting restrictions?"
            , "QUESTION_BREAK"
            , "Perfect! That concludes our training!"
            , "Congratulations! You have now completed FEAT {D}! :D"
            , "FEAT_COMPLETION_CHECK"
            , "I am now adding your name to the MPTS. Please wait patiently!"
            , "MPTS_POSTING"
            , "All done! You are now dismissed, let's head back to HQ!"
            , "HQ_COMMAND"]

; F1-F4 - Speed adjustment
F1::
    lineDelay := 8000
    ToolTip, Speed set to 8000ms (slowest)
    SetTimer, RemoveToolTip, 1000
return

F2::
    lineDelay := 7000
    ToolTip, Speed set to 7000ms (slow)
    SetTimer, RemoveToolTip, 1000
return

F3::
    lineDelay := 6000
    ToolTip, Speed set to 6000ms (medium - default)
    SetTimer, RemoveToolTip, 1000
return

F4::
    lineDelay := 5000
    ToolTip, Speed set to 5000ms (fast)
    SetTimer, RemoveToolTip, 1000
return

; F8 - Start/Resume typing
F8::
    if (!typing && !waitingToSend) {
        ; Starting fresh
        typing := true
        paused := false
        Gosub, StartTyping
    } else if (paused && waitingToSend) {
        ; Resuming after pause during delay - send the pending message
        paused := false
        typing := true
        Send, +{Enter}
        waitingToSend := false
        currentLine++
        Gosub, ContinueTyping
    } else if (paused) {
        ; Normal resume
        paused := false
        typing := true
        ToolTip, Resumed typing...
        SetTimer, RemoveToolTip, 1000
        Gosub, ContinueTyping
    }
return

; F9 - Pause typing
F9::
    if (typing) {
        if (currentlyTyping) {
            paused := true
            ToolTip, Will pause after current message completes...
            SetTimer, RemoveToolTip, 2000
        } else {
            paused := true
            typing := false
            ToolTip, Typing paused. Press F8 to resume or F10 to reset.
            SetTimer, RemoveToolTip, 3000
        }
    }
return

; F10 - Reset to beginning
F10::
    typing := false
    paused := false
    currentLine := 1
    waitingToSend := false
    ToolTip, Reset to beginning.
    SetTimer, RemoveToolTip, 1000
return

StartTyping:
    ToolTip, Starting FEAT {D} autotyper... F1-F4 for speed`, F9 to pause`, F10 to reset
    SetTimer, RemoveToolTip, 2000
    
    Loop {
        if (!typing) {
            break
        }
        
        if (paused) {
            typing := false
            ToolTip, Typing paused. Press F8 to resume or F10 to reset.
            SetTimer, RemoveToolTip, 3000
            break
        }
        
        if (currentLine > textLines.Length()) {
            typing := false
            ToolTip, Training complete!
            SetTimer, RemoveToolTip, 2000
            break
        }
        
        currentText := textLines[currentLine]
        
        if (currentText = "FEAT_REQUEST_BREAK") {
            ToolTip, Request the Hallway tele from DDO`, Have them line up in front of the Hallway tele`, Press F8 to continue when ready.
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "RELOCATION_BREAK") {
            ToolTip, Wait for trainees to relocate to FEAT Hallway`, Press F8 to continue when ready.
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "QUESTION_BREAK") {
            ToolTip, Wait for response Yes/No <RANK>`, Press F8 to continue after they respond.
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "COLOR_CHANGE_GREEN") {
            ToolTip, CHANGE TEXT COLOR TO GREEN before continuing`, (Announcement text uses green)`, Press F8 when text color is set to GREEN
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "COLOR_CHANGE_BLUE") {
            ToolTip, CHANGE TEXT COLOR TO BLUE before continuing`, (Training content uses blue)`, Press F8 when text color is set to BLUE
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "FEAT_COMPLETION_CHECK") {
            MsgBox, 4, FEAT Completion Check, Does the trainee have FEATs {A} and {N} in their motto?`n`nClick YES if they have both {A} and {N}`nClick NO if they don't have both
            IfMsgBox Yes
            {
                currentlyTyping := true
                SendRaw, Please delete {A} and {N} from your stack and replace it with {?}.
                Send, +{Enter}
                currentlyTyping := false
            }
            else
            {
                currentlyTyping := true
                SendRaw, Please add {D} to your motto.
                Send, +{Enter}
                currentlyTyping := false
            }
            currentLine++
            
            if (typing && !paused) {
                delayRemaining := lineDelay
                while (delayRemaining > 0 && typing && !paused) {
                    sleepTime := Min(delayRemaining, 100)
                    Sleep, %sleepTime%
                    delayRemaining -= sleepTime
                }
            }
            continue
        }
        else if (currentText = "MPTS_POSTING") {
            ToolTip, Post names on MPTS`, Format: FEAT {D} Rank - Name [Trainer] DD MMM YY`, Press F8 when complete.
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "HQ_COMMAND") {
            ToolTip, Training complete! Use :hq command to send everyone back to HQ.
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        
        ; Paste text into chat bar instantly
        currentlyTyping := true
        SendRaw, %currentText%
        currentlyTyping := false
        waitingToSend := true
        
        ; Wait for delay, then send the message
        if (typing && !paused) {
            delayRemaining := lineDelay
            while (delayRemaining > 0 && typing && !paused) {
                sleepTime := Min(delayRemaining, 100)
                Sleep, %sleepTime%
                delayRemaining -= sleepTime
            }
        }
        
        ; Send the message if still typing and not paused
        if (typing && !paused) {
            Send, +{Enter}
            waitingToSend := false
            currentLine++
        } else if (paused) {
            ; If paused during delay, message will be sent when resumed
            typing := false
            ToolTip, Typing paused. Message ready to send. Press F8 to resume and send.
            SetTimer, RemoveToolTip, 3000
            break
        }
        
        ; Check if next line is a break before adding delay
        if (currentLine <= textLines.Length()) {
            nextText := textLines[currentLine]
            if (nextText = "QUESTION_BREAK" || nextText = "FEAT_REQUEST_BREAK" || nextText = "RELOCATION_BREAK" || nextText = "COLOR_CHANGE_GREEN" || nextText = "COLOR_CHANGE_BLUE" || nextText = "FEAT_COMPLETION_CHECK" || nextText = "MPTS_POSTING" || nextText = "HQ_COMMAND") {
                ; Skip delay if next line is a break
                continue
            }
        }
    }
return

ContinueTyping:
    typing := true
    paused := false
    Gosub, StartTyping
return

RemoveToolTip:
    ToolTip
    SetTimer, RemoveToolTip, Off
return

; ESC to exit script
Esc::ExitApp