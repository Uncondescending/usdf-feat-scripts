; FEAT R - Recruitment Training AutoTyper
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
lineDelay := 5000
currentlyTyping := false

; Training script lines
textLines := ["COLOR_CHANGE_GREEN"
            , "I will now be hosting FEAT {R} - Recruitment Training."
            , "Please do not line up until instructed."
            , "This is for personnel E1+ (SR/Pvt/PVT/AB)."
            , "This FEAT will take approximately 10 minutes."
            , "If you do not have this FEAT, you are encouraged to attend."
            , "If you are E1+ and do not have R or & in your FEAT stack, please line up in front of me now!"
            , "FEAT_REQUEST_BREAK"
            , "Please enter the tele and wait for me in the Hallway."
            , "RELOCATION_BREAK"
            , "COLOR_CHANGE_BLUE"
            , "Welcome to FEAT {R} - Recruitment Training. I shall be your instructor today."
            , "This session builds upon what you already learned in initial training."
            , "It will make you a more effective recruiter in the front row-"
            , "-and what to be mindful of when doing so."
            , "Please do not talk unless asked or instructed. In this FEAT we will be discussing how to recruit."
            , "If I get disconnected at any point during this training please wait patiently inside this room."
            , "If I or my replacement does not come within 10 minutes head back to HQ."
            , "When responding to me please reply with ""Yes/No " . currentRank . ", " . myName . """."
            , "Do you have any questions before we begin?"
            , "QUESTION_BREAK"
            , "Good. Let's start with recruitment basics."
            , "When on the Front Row, you will often come across guests who are interested in joining USDF."
            , "When a guest enters the room, welcome them and provide assistance."
            , "Try to use correct spelling and grammar when recruiting."
            , "An example of how to greet them might be, ""Welcome [Name] to USDF, how may I help you?"""
            , "Remember, you are the first representative that the civilian will meet."
            , "We want to make the best impression possible for potential recruits."
            , "Be sure to check that their name is appropriate before asking if they'd like to join USDF."
            , "Once ready, have them follow the recruitment steps you learned in IRDT-"
            , "-and make sure their profile visibility and online status are set to public."
            , "When someone has sat down in front of you, it is highly recommended you place your full-"
            , "-attention on the recruit and refrain from random discussion with other personnel or guests."
            , "Please note that people with temporary ""visitor"", ""guest"" or ""name"" usernames can not be-"
            , "-recruited, and should be instructed to change their username instead."
            , "If the civilian has questions or difficulty understanding, do not get frustrated."
            , "Remain calm and professional and try explaining the instructions differently."
            , "Do you have any questions about recruitment basics and proper conduct?"
            , "QUESTION_BREAK"
            , "Alright. Now let me explain how to identify non-recruitable individuals."
            , "Although we would like to recruit all civilians that enter our lobby, this is not always possible."
            , "We allow 10 minutes per recruit before deeming them non-recruitable so it is important to-"
            , "-keep an eye on the clock so you are not wasting your time."
            , "There are a couple ways to identify a ""troll"":"
            , "1. Account creation date. New creation dates are possibly clones of current players-"
            , "-attempting to harass current personnel."
            , "Not all new players are trolls, so we will recruit them provided their behavior is acceptable."
            , "Notify an officer if a civilian's behavior is unacceptable."
            , "2. Amount of Friends. Low friend count is another sign of a troll or clone."
            , "Be wary of these accounts but remember, unless they show malicious behavior they may still join."
            , "Remain professional and courteous always, even if you meet a troll."
            , "Think outside the box if your explanation isn't working with the recruit."
            , "Lastly, use your best judgment when deeming someone non-recruitable and if in doubt, ask for help."
            , "Do you have any questions about identifying trolls and non-recruitable individuals?"
            , "QUESTION_BREAK"
            , "Excellent. That concludes the training."
            , "Congratulations, you have now completed FEAT {R}!"
            , "FEAT_COMPLETION_CHECK"
            , "Everything inside the brackets {} will be referred to as a ""stack"" from now on."
            , "Letters in your stack should always be listed in alphabetical order, followed by symbols/numbers."
            , "You can find more information about FEATs by asking the Information Desk."
            , "I am now going to document this training, please wait until you are dismissed."
            , "MPTS_POSTING"
            , "Done, you are now dismissed!"
            , "Let's head back to HQ!"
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
    ToolTip, Speed set to 6000ms (medium)
    SetTimer, RemoveToolTip, 1000
return

F4::
    lineDelay := 5000
    ToolTip, Speed set to 5000ms (fast - default)
    SetTimer, RemoveToolTip, 1000
return

; F8 - Start/Resume typing
F8::
    if (!typing) {
        typing := true
        paused := false
        Gosub, StartTyping
    } else if (paused) {
        paused := false
        ToolTip, Resumed typing...
        SetTimer, RemoveToolTip, 1000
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
    ToolTip, Reset to beginning.
    SetTimer, RemoveToolTip, 1000
return

StartTyping:
    ToolTip, Starting FEAT {R} autotyper... F1-F4 for speed`, F9 to pause`, F10 to reset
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
            MsgBox, 4, FEAT Completion Check, Does the trainee have FEATs {G}, {J}, {T} and {H} in their motto?`n`nClick YES if they have all four {G}, {J}, {T}, {H}`nClick NO if they don't have all four
            IfMsgBox Yes
            {
                currentlyTyping := true
                SendRaw, Please delete {G}, {J}, {T} and {H} from your stack and replace it with the symbol {&}.
                Send, +{Enter}
                currentlyTyping := false
            }
            else
            {
                currentlyTyping := true
                SendRaw, Since this is your first FEAT, you may add {R} at the end of your motto.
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
            ToolTip, Post names on MPTS`, Format: FEAT {R} Rank - Name [Trainer] DD MMM YY`, Press F8 when complete.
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
        
        currentlyTyping := true
        SendRaw, %currentText%
        Send, +{Enter}
        currentlyTyping := false
        currentLine++
        
        if (paused) {
            typing := false
            ToolTip, Typing paused. Press F8 to resume or F10 to reset.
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
        
        if (typing && !paused) {
            delayRemaining := lineDelay
            while (delayRemaining > 0 && typing && !paused) {
                sleepTime := Min(delayRemaining, 100)
                Sleep, %sleepTime%
                delayRemaining -= sleepTime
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