; FEAT K - Knowledge of Legislation AutoTyper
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
            , "I will now be hosting FEAT {K} - Knowledge of Legislation."
            , "Please do not line up until instructed."
            , "This FEAT is for those ranked E4 and above."
            , "This FEAT will take approximately 10 - 15 minutes."
            , "If you do not have this FEAT, you are encouraged to attend."
            , "If you are E4+ and do not have K or ! in your FEAT stack, please line up in front of me now!"
            , "FEAT_REQUEST_BREAK"
            , "Please head through the tele and wait for me in the FEAT hallway."
            , "RELOCATION_BREAK"
            , "COLOR_CHANGE_BLUE"
            , "Welcome to FEAT {K} - Knowledge of Legislation."
            , "Since this serves as a training, please do not talk unless asked to do so."
            , "This training will cover USDF's current legislation."
            , "The legislation for USDF are the main rules and are split into sections."
            , "At any time, you may view the complete legislation under the Regulations board on the forum."
            , "If I get disconnected at any point during this training please wait patiently inside this room."
            , "If I or my replacement does not come within 10 minutes head back to HQ."
            , "When responding to me please reply with \"Yes/No " . currentRank . ", " . myName . "\"."
            , "Any questions before we start?"
            , "QUESTION_BREAK"
            , "Workers' and their Fundamental Rights can be divided into three sections."
            , "Freedom of Expression, Freedom from Discrimination and Freedom of Association."
            , "Freedom of Expression allows us to explain our opinions but we do NOT do the following:"
            , "Break the Habbo Way, conflict the RTP or offend any public listening space."
            , "Freedom from Discrimination ensures no one is discriminated or given unfair advantage based on:"
            , "Race, Religion, Age, Personal interest or hobbies, Sexuality, Gender, appearance, or Disability."
            , "Freedom of Association allows us the freedom to leave the USDF towards making a new Agency/Military."
            , "For more information please refer to Regulation 1."
            , "Do you have any questions about workers' fundamental rights?"
            , "QUESTION_BREAK"
            , "Everyone has the right to work in USDF;"
            , "unless individuals have malicious intent against USDF, or are breaking the regulations."
            , "Personnel may resign at any time, although we recommend assessing if a-"
            , "-leave or reserve duty is more appropriate for the personnel's situation."
            , "Personnel can request both in the \"Leave and Reserve Requests\" board on the forums."
            , "If personnel need some advice, they can check out the 'Reach Out Program', located in-"
            , "-the Official Programs on the forums."
            , "Dishonorable Discharges are given as a last resort in USDF, Dishonorable Discharges-"
            , "-are given in accordance with Regulation 4 and Regulation 8."
            , "Habbos with a Dishonorable Discharge need to seek a pardon with the OJAG before they-"
            , "-are allowed to rejoin. These individuals may not rejoin USDF without a pardon."
            , "Individuals can request a pardon by accessing the 'Reinstate' link on the PTS."
            , "Do you have any questions?"
            , "QUESTION_BREAK"
            , "All personnel are to be in full uniform and motto (as well as the correct badge -- Personnel ID/-"
            , "-Top Performer/Veteran or Friends & Supporters if you do not have any of the former) while in HQ."
            , "Personnel should always make an effort to use correct grammar and spelling in USDF."
            , "Outside of workstations, you must not stand around on the working floor."
            , "(W5 MIDN/OC+ may stand on the sides of the DDO station to assume the Officer Command position)."
            , "Personnel should not share any personal information with others on any official USDF communication-"
            , "-platform (Discord, Forums, etc)."
            , "Try to limit off-topic discussions to the designated off-topic areas only, such as the R&R area."
            , "Do you have any questions?"
            , "QUESTION_BREAK"
            , "Alternative Accounts are permitted in the USDF."
            , "However, personnel are limited to 3 and only 1 can be enlisted in USDF at any given time."
            , "Failure to follow this policy will result in a one-rank demotion per offense."
            , "Personnel cannot work on their alternative accounts, unless approved by Senior Command."
            , "However, if personnel need to change your Habbo account, the individual must inform the-"
            , "-JSIG by filling out the form linked on the Procedure 11 thread."
            , "The NSA, USD I&S, CDR SOCOM, and/or JSIG authorizes and monitors-"
            , "-the use of alternate accounts used by USDF personnel."
            , "Personnel may use their alternate account once posted and will receive further confirmation-"
            , "-from the JSIG once reviewed."
            , "Do you have any questions about alt account policies?"
            , "QUESTION_BREAK"
            , "Personnel are permitted to be in personal relationships, but there are a few restrictions."
            , "Relationships include: dating, close friendships, and members of your family."
            , "If you are in a relationship with a subordinate, they can't be in your office and vice versa."
            , "If you are in a relationship with a subordinate, you can't promote them and vice versa."
            , "Do not make a habit of showing your affection in HQ."
            , "Also, you can't host any FEATs for them, and they can't host FEATs for you."
            , "Officers are strongly discouraged from dating any WO/NCOs."
            , "Do you have any final questions about relationship regulations?"
            , "QUESTION_BREAK"
            , "Awesome! That concludes the training!"
            , "You have now completed FEAT {K}!"
            , "FEAT_COMPLETION_CHECK"
            , "I am now adding your name to the MPTS. Please wait patiently!"
            , "MPTS_POSTING"
            , "All done! You are now dismissed! Let's head back to HQ!"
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
    ToolTip, Starting FEAT {K} autotyper... F1-F4 for speed`, F9 to pause`, F10 to reset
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
            MsgBox, 4, FEAT Completion Check, Does the trainee have FEATs {U} and {P} in their motto?`n`nClick YES if they have both {U} and {P}`nClick NO if they don't have both
            IfMsgBox Yes
            {
                currentlyTyping := true
                SendRaw, Please delete {U} and {P} from your stack and replace it with the symbol {!}.
                Send, +{Enter}
                currentlyTyping := false
            }
            else
            {
                currentlyTyping := true
                SendRaw, Please add {K} to your stack.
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
            ToolTip, Post names on MPTS`, Format: FEAT {K} Rank - Name [Trainer] DD MMM YY`, Press F8 when complete.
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