; FEAT P - Performance Expectations, Pay & Rewards AutoTyper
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
            , "I will now be hosting FEAT {P} - Performance Expectations, Pay & Rewards."
            , "Please do not line up until instructed."
            , "This FEAT is for those ranked E4 and above."
            , "This FEAT will take approximately 10 minutes."
            , "If you do not have this FEAT, you are encouraged to attend."
            , "If you are E4+ and do not have P or ! in your FEAT stack, please line up in front of me now!"
            , "FEAT_REQUEST_BREAK"
            , "Please head through the tele and wait for me in the FEAT hallway."
            , "RELOCATION_BREAK"
            , "COLOR_CHANGE_BLUE"
            , "Welcome to FEAT {P} - Performance Expectations, Pay & Rewards."
            , "Since this serves as an actual training, please do not talk unless instructed."
            , "In this FEAT we will be discussing the payment programs that we use here at USDF -"
            , "in order to reward personnel for their hard work and determination."
            , "If I get disconnected at any point during this training please wait patiently inside this room."
            , "If I or my replacement does not come within 10 minutes head back to HQ."
            , "When responding to me please reply with ""Yes/No " . currentRank . ", " . myName . """."
            , "Do you have any questions before we begin?"
            , "QUESTION_BREAK"
            , "Alrighty! Let's start with our payment system."
            , "USDF has a unique system used in order to determine who gets paid. Getting paid isn't automatic."
            , "Now that you have reached the paygrade of E4, you are able to join offices."
            , "Once you are in an office, you are allowed to claim Standard of Work (SoW) points."
            , "Every bit of work you do in the HQ and your office can be claimed as SoW on the PTS work tracker."
            , "The work tracker resets every month, with points converted to coins on a 10:2 ratio."
            , "Senior command will announce in the following month when you may collect pay."
            , "The 5 personnel with the most SoWs are considered Top Performers and will be able to -"
            , "claim additional pay up to an extra 75 credits."
            , "Not meeting Standard of Work expectations can lead to consequences within your office."
            , "If you do not meet the SoW quota one week, you will receive an office strike, -"
            , "this is your first warning."
            , "You will receive your second strike, and a reach-out from your Office Command, if -"
            , "you do not reach the quota for a second week."
            , "Upon your third strike, you will be removed from your office."
            , "These strikes will expire a month after being issued."
            , "If you require an exemption and cannot complete Standard of Work quota on time, -"
            , "reach out to your Chain of Command, and they can assist you."
            , "Do you have any questions about Standard of Work points and office expectations?"
            , "QUESTION_BREAK"
            , "Awesome! Let me explain Activity Points."
            , "Another way of getting paid is by receiving Activity Points (APs)."
            , "APs are awarded to personnel who are actively engaging in the HQ by Officers or WOs."
            , "Once awarded, the Officer or WO will upload the AP to your work tracker for you."
            , "The 5 personnel with the most APs by the end of the month will receive extra credits."
            , "Don't worry though, SoW and APs will be explained again by your office in their academy."
            , "Do you have any questions about Activity Points?"
            , "QUESTION_BREAK"
            , "Perfect! Now go over promotion expectations."
            , "Now that you have reached the rank of E4+, there are certain requirements that must be -"
            , "met first before you can be promoted."
            , "The best way to get promoted is to ensure that you obtain all FEATs available to you."
            , "You should also join an Office (like training or public affairs) as soon as possible."
            , "Standard of Work and Activity Points are often used as evidence of your activity for promotions."
            , "It's important to know that service time is also taken into consideration when it comes to -"
            , "promotions. Ask the info desk in HQ about service time, RST and MST if you would like to know more."
            , "Do you have any questions about performance expectations and promotion requirements?"
            , "QUESTION_BREAK"
            , "Very good!"
            , "You can also get rewarded and recognized for your efforts from the In the Spotlight initiative."
            , "Each month, members of Senior Command select personnel based on their work ethic, -"
            , "conduct and contributions to be put in the spotlight and thanked for their efforts."
            , "Those selected may join the Distinguished Service badge and are placed in a raffle to win a HC Box."
            , "The Distinguished Service badge aims to reward those that go above and beyond to exhibit loyalty, -"
            , "dedication, and do their share of contributions towards USDF's success and growth."
            , "Only a few members can be selected each month, so do not be disheartened if you are not chosen."
            , "Do you have any final questions about pay, performance expectations, or recognition programs?"
            , "QUESTION_BREAK"
            , "Excellent! That concludes the training!"
            , "Congratulations! You have now completed FEAT {P}! :D"
            , "FEAT_COMPLETION_CHECK"
            , "I am now adding your name to the MPTS. Please wait patiently."
            , "MPTS_POSTING"
            , "All done, you are now dismissed!"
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
    ToolTip, Starting FEAT {P} autotyper... F1-F4 for speed`, F9 to pause`, F10 to reset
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
            MsgBox, 4, FEAT Completion Check, Does the trainee have FEATs {U} and {K} in their motto?`n`nClick YES if they have both {U} and {K}`nClick NO if they don't have both
            IfMsgBox Yes
            {
                currentlyTyping := true
                SendRaw, Please delete {U} and {K} from your stack and replace it with the symbol {!}.
                Send, +{Enter}
                currentlyTyping := false
            }
            else
            {
                currentlyTyping := true
                SendRaw, Please add {P} to your stack.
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
            ToolTip, Post names on MPTS`, Format: FEAT {P} Rank - Name [Trainer] DD MMM YY`, Press F8 when complete.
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