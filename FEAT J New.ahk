; FEAT J - Online Security Training AutoTyper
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
            , "I will now be hosting FEAT {J} - Online Security Training."
            , "Please do not line up until instructed."
            , "This FEAT is for those ranked E2 and above."
            , "This FEAT will take approximately 10 minutes."
            , "If you do not have this FEAT, you are encouraged to attend."
            , "If you are E2+ and do not have J or & in your FEAT stack, please line up in front of me now!"
            , "FEAT_REQUEST_BREAK"
            , "Please head through the tele and wait for me in the FEAT hallway."
            , "RELOCATION_BREAK"
            , "COLOR_CHANGE_BLUE"
            , "Welcome to FEAT {J} - Online Security Training, I am your instructor for today."
            , "This training will show you how to keep your account on Habbo safe."
            , "Since this is an actual training please do not talk unless you are asked to do so."
            , "If I get disconnected at any point during this training please wait patiently inside this room."
            , "If I or my replacement does not come within 10 minutes head back to HQ."
            , "When responding to me please reply with \"Yes/No " . currentRank . ", " . myName . "\"."
            , "Any questions before we begin?"
            , "QUESTION_BREAK"
            , "Some Habbo players' main intention is to build profiles, ranging anywhere from-"
            , "-where you live, relatives' names, pet names, and even an IP (Internet Protocol)."
            , "Often these people will use this information by posting it online."
            , "There are many ways you can prevent yourself from becoming a victim."
            , "People may bring up personal information in casual conversation to get information."
            , "You should ALWAYS be aware of the conversation you're holding and the answers that you give."
            , "You should NEVER fully give out your personal details such as your name, location, family relatives,"
            , "social media accounts, or your email to name a few examples."
            , "Keep Habbo and real life things separate."
            , "Do you have any questions about protecting your personal information?"
            , "QUESTION_BREAK"
            , "If you give out an email address that is linked to your Habbo account, this could be harmful."
            , "If they know your email address, then your account could get compromised."
            , "If you open an email and click anything from Habbo users, it can compromise your account."
            , "The offender can get access to other personal information like bank account numbers for example."
            , "You should NEVER click or visit anything that you are not familiar with."
            , "Do you have any questions about malicious links and email security?"
            , "QUESTION_BREAK"
            , "There is a common security risk USDF personnel encounter from time to time."
            , "If you ever receive a message on Habbo, from a friend or other, stating that you have placed top ten-"
            , "-on an external site, DO NOT visit the link they share."
            , "These hackers are trying to ascertain your Habbo details for when you login."
            , "If this message comes from a friend, please be aware that they may have fallen victim to the scam-"
            , "-and it is the hackers giving you the unsafe link through your friend's account."
            , "If that friend works at USDF, best to forward it to any CWO or Officer at the Info Desk."
            , "Do you have any questions about this particular security risk?"
            , "QUESTION_BREAK"
            , "While online, it is highly recommended that you have a third-party antivirus software-"
            , "-(i.e. Malwarebytes Anti-malware, Bitdefender, etc)-"
            , "-and that you are using a Virtual Private Network (VPN)."
            , "Antivirus software will protect your computer from threats, warning and acting to quarantine or-"
            , "-destroy such threats before they impact your system."
            , "While antivirus software protects your computer, it is not 100% effective-"
            , "-and unsafe practices online can result in your computer being infected."
            , "VPNs help to mask your IP while online, and therefore increase your anonymity."
            , "The use of VPNs is recommended because if someone obtains your IP,-"
            , "-they will not be able to view the real IP as it is hidden by the VPN."
            , "Do you have any questions about VPNs and antivirus software?"
            , "QUESTION_BREAK"
            , "Sometimes malicious content can be promoted through advertisements,-"
            , "-so an ad-blocker can be used to effectively block out these threats."
            , "While USDF does not endorse any particular kind of ad-blocker, these can be-"
            , "-found in the store or extensions section of most browsers."
            , "Do you have any questions about ad-blockers?"
            , "QUESTION_BREAK"
            , "In a nutshell, every bit of information that you give out could be used against you - whether it be-"
            , "-someone building a personal profile, or gathering information to possibly hack your account."
            , "Always be aware of your surroundings and the conversations you hold."
            , "In the event you believe someone has malicious intentions against you, fill out a complaint form."
            , "Always take screenshots if you believe you are being targeted, for legal proof."
            , "Do you have any final questions about online security?"
            , "QUESTION_BREAK"
            , "Excellent! That concludes the training!"
            , "Thank you for attending this online security class!"
            , "Please practice these tips and keep yourself safe!"
            , "You have now completed FEAT {J}!"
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
    ToolTip, Starting FEAT {J} autotyper... F1-F4 for speed`, F9 to pause`, F10 to reset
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
            MsgBox, 4, FEAT Completion Check, Does the trainee have FEATs {R} {H} {T} and {G} in their motto?`n`nClick YES if they have all four: {R} {H} {T} {G}`nClick NO if they don't have all four
            IfMsgBox Yes
            {
                currentlyTyping := true
                SendRaw, Please delete {R}, {H}, {T} and {G} from your stack and replace it with the symbol {&}.
                Send, +{Enter}
                currentlyTyping := false
            }
            else
            {
                currentlyTyping := true
                SendRaw, Please add {J} to your stack.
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
            ToolTip, Post names on MPTS`, Format: FEAT {J} Rank - Name [Trainer] DD MMM YY`, Press F8 when complete.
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