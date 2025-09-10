; FEAT G - Good Communication Skills AutoTyper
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
            , "I will now be hosting FEAT {G} - Good Communication Skills."
            , "Please do not line up until instructed."
            , "This FEAT is for those ranked E2 and above."
            , "This FEAT will take approximately 10 minutes."
            , "If you do not have this FEAT, you are encouraged to attend."
            , "If you are E2+ and do not have G or & in your FEAT stack, please line up in front of me now!"
            , "FEAT_REQUEST_BREAK"
            , "Please head through the tele and wait for me in the FEAT hallway."
            , "RELOCATION_BREAK"
            , "COLOR_CHANGE_BLUE"
            , "Welcome to FEAT {G}, Good Communication Skills."
            , "In this FEAT, you will learn one of the key aspects and foundations of USDF;"
            , "something that will assist you daily when interacting with personnel and civilians."
            , "Since this serves as an actual training, please do not talk unless asked."
            , "If I get disconnected at any point during this training please wait patiently inside this room."
            , "If I or my replacement does not come back within 10 minutes head back to HQ."
            , "When responding to me please reply with \"Yes/No " . currentRank . ", " . myName . "\"."
            , "Any questions before we begin?"
            , "QUESTION_BREAK"
            , "At USDF, communication skills are vital to ensuring that everyone has a positive experience."
            , "When you take a deeper look into what proper communication skills are,"
            , "you find there are ways to ensure you come across in the best light possible-"
            , "-so that you are positively received."
            , "These can be demonstrated through a variety of ways, such as: Activity, Feedback, and Honesty."
            , "We will be going through three main skills applicable to you in today's session."
            , "Not only do these help you in USDF, but can also benefit you in the real world, so take note!"
            , "Do you have any questions so far?"
            , "QUESTION_BREAK"
            , "At USDF, patience is key when carrying out any duties you may have or when interacting with others."
            , "For instance, if the enlisted you are recruiting find themselves struggling to join the group badge,"
            , "rather than getting frustrated at their problem, you should demonstrate patience-"
            , "-and calmly explain the situation, perhaps in a different way so they can understand more easily."
            , "Getting frustrated at the person for not understanding what you are saying or being slow-"
            , "-will reflect badly on yourself, and on USDF as an organization."
            , "Do you have any questions?"
            , "QUESTION_BREAK"
            , "In USDF, it is important to take note of how we address those of-"
            , "-equal rank, our subordinates, and superiors."
            , "This is outlined by the Proper Address Procedure that is applicable regardless of rank."
            , "When speaking to a CWO or officer, you should call them \"sir\" if male or \"ma'am\" if female."
            , "If the CWO or officer requests you to call them by rank/name only, you should respectfully do so."
            , "Everyone else should be referred to by their rank; for example:"
            , "if given an order by a Sergeant, you would respond with, \"Yes, Sgt.\""
            , "You can see which paygrade a rank is in by looking at the Yellow Stickies in the VIP area."
            , "Keep in mind that this is a lot to remember, and we don't expect you to be perfect."
            , "You will be corrected if you make a mistake-"
            , "-and it's important that you learn the correction for the next time."
            , "Visit the info desk if you have any questions regarding addressing personnel after this session."
            , "Do you have any questions regarding addressing USDF personnel?"
            , "QUESTION_BREAK"
            , "Professionalism and politeness are closely linked."
            , "If you are impolite to someone, you are not acting in a professional manner."
            , "Manners such as saying \"please\" and \"thank you\" when requesting a FEAT go a long way,"
            , "and people will form a much higher opinion of you if you act politely towards them."
            , "In short, looking out for people, and being nice to them goes a long way at USDF,"
            , "so make sure you establish yourself as a polite individual, and it may be recognized."
            , "Do you have any final questions about anything covered in this FEAT?"
            , "QUESTION_BREAK"
            , "Excellent! That concludes the training!"
            , "Congratulations! You have now completed FEAT {G}! :D"
            , "FEAT_COMPLETION_CHECK"
            , "I am now going to document this training, please wait until you are dismissed!"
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
    ToolTip, Starting FEAT {G} autotyper... F1-F4 for speed`, F9 to pause`, F10 to reset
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
        
        if (currentText = "QUESTION_BREAK") {
            ToolTip, Wait for response Yes/No <RANK>`, Press F8 to continue after they respond.
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "FEAT_REQUEST_BREAK") {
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
            MsgBox, 4, FEAT Completion Check, Does the trainee have FEATs {R} {J} {T} and {H} in their motto?`n`nClick YES if they have all four: {R} {J} {T} {H}`nClick NO if they don't have all four
            IfMsgBox Yes
            {
                currentlyTyping := true
                SendRaw, Please delete {R}, {J}, {T} and {H} from your stack and replace it with the symbol {&}.
                Send, +{Enter}
                currentlyTyping := false
            }
            else
            {
                currentlyTyping := true
                SendRaw, Please add {G} to your motto.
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
            ToolTip, Post names on MPTS`, Format: FEAT {G} Rank - Name [Trainer] DD MMM YY`, Press F8 when complete.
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