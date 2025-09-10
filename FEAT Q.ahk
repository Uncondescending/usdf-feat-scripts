; FEAT Q - Advanced Security Training AutoTyper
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
            , "I will now be hosting FEAT {Q} - Advanced Security Training."
            , "Please do not line up until instructed."
            , "This FEAT is for those ranked E8 and above."
            , "This FEAT will take approximately 10 minutes."
            , "If you do not have this FEAT, you are encouraged to attend."
            , "Please line up in front of me now!"
            , "FEAT_REQUEST_BREAK"
            , "Please head through the tele and wait for me in the Hallway."
            , "RELOCATION_BREAK"
            , "COLOR_CHANGE_BLUE"
            , "Welcome to FEAT {Q} - Advanced Security Training. I shall be your instructor."
            , "Since this serves as an actual training, please do not talk unless instructed."
            , "This training is conducted to enlighten you on advanced security training."
            , "If I get disconnected at any point during this training please wait patiently inside this room."
            , "If I or my replacement does not come within 10 minutes, head back to HQ."
            , "When responding to me please reply with ""Yes/No " . currentRank . ", " . myName . """."
            , "Do you have any questions before we begin?"
            , "QUESTION_BREAK"
            , "Good. Let's start with password security."
            , "Having a strong password for your Habbo & USDF accounts is very important."
            , "This also applies to any account that you use on the internet."
            , "A strong password prevents individuals with malicious intent from gaining access -"
            , "to your account and personal information."
            , "For USDF, you should have a strong password for each platform -"
            , "you have while employed here."
            , "Hackers can and will easily obtain weaker passwords in a matter of seconds."
            , "To make sure your accounts are kept safe, here are some tips you should follow:"
            , "Make sure your passwords are long with random symbols, numbers, and -"
            , "a mix of capital/lowercase letters."
            , "Online Password Generators can be used for choosing a strong password."
            , "Make sure your passwords are kept in a secure location, not somewhere that can be found."
            , "It is good practice to change your passwords every 3 to 6 months."
            , "Make sure you are not using the same password for multiple accounts or websites."
            , "Never share your password with anyone."
            , "Do you have any questions about password security and best practices?"
            , "QUESTION_BREAK"
            , "Alright. Let me explain Two-Factor Authentication."
            , "2FA, or Two-Factor Authentication, is an authentication procedure that strengthens your -"
            , "account's security by requiring two methods of verification."
            , "When logging into an account with 2FA enabled, such as Discord, you will be asked to -"
            , "enter a code to verify that it is you attempting to log in to your account."
            , "These codes are randomized every few seconds and will expire after a short duration."
            , "There are many programs that offer Two-Factor Authentications, such as Google Authenticator."
            , "These programs can be downloaded on your browser, or computer, or used on your phone."
            , "It is highly recommended that you download and install an authenticator to protect your account."
            , "As a reminder, enabling 2FA across our USDF platforms -"
            , "is highly crucial to secure access to your account."
            , "These platforms include your accounts on our forums, PTS, Discord, and USDF mail."
            , "Do you have any questions about Two-Factor Authentication?"
            , "QUESTION_BREAK"
            , "Good. Now let's cover what to do if your account is compromised."
            , "In extremely rare cases, you may be a victim of having your account compromised."
            , "This can happen by having a weak password, not enabling 2FA, or not securing your information."
            , "In the scenario where your account becomes compromised, you must immediately fill out and -"
            , "post a form on forums, under the Compromised and Alternate Accounts Request thread."
            , "It is extremely vital that you follow the instructions exactly as they are mentioned."
            , "Personnel with compromised accounts may be removed from USDF platform(s) until the USD I&S -"
            , "has appropriately reviewed and actioned their form."
            , "The first instance of an individual's account becoming compromised will result in a -"
            , "promotion lock, at minimum."
            , "Any instance(s) of an individual's account becoming compromised a second time -"
            , "will result in an immediate never rehire."
            , "Personnel security is our top priority, we extend our security on all USDF platforms, -"
            , "including Habbo account(s), USDF forum account, and USDF discord account."
            , "Do you have any questions about account compromise procedures?"
            , "QUESTION_BREAK"
            , "Excellent. That concludes the training."
            , "Congratulations! You have passed FEAT {Q}!"
            , "Please just add {Q} to your motto."
            , "I am now adding your name to the MPTS. Please wait patiently."
            , "MPTS_POSTING"
            , "Dismissed! Please head back to HQ."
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
    ToolTip, Starting FEAT {Q} autotyper... F1-F4 for speed`, F9 to pause`, F10 to reset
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
        else if (currentText = "MPTS_POSTING") {
            ToolTip, Post names on MPTS`, Format: FEAT {Q} Rank - Name [Trainer] DD MMM YY`, Press F8 when complete.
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
            if (nextText = "QUESTION_BREAK" || nextText = "FEAT_REQUEST_BREAK" || nextText = "RELOCATION_BREAK" || nextText = "COLOR_CHANGE_GREEN" || nextText = "COLOR_CHANGE_BLUE" || nextText = "MPTS_POSTING" || nextText = "HQ_COMMAND") {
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