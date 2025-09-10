; FEAT {A} - Action Request Forms AutoTyper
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
            , "I will now be hosting FEAT {A} - Action Request Forms. Please do not line up until instructed."
            , "This FEAT is for those ranked E5 and above and will take approximately 15 - 20 minutes."
            , "If you do not have this FEAT, you are encouraged to attend."
            , "If you are E5+ and do not have A or ? in your FEAT stack, please line up in front of me now."
            , "FEAT_REQUEST_BREAK"
            , "Please head through the tele and wait for me in the FEAT hallway!"
            , "RELOCATION_BREAK"
            , "COLOR_CHANGE_BLUE"
            , "Welcome to FEAT {A} - Action Request Forms. I shall be your instructor."
            , "Since this serves as an actual training, please do not talk unless instructed."
            , "In this FEAT, we will be discussing the various complaint forms available to USDF personnel-"
            , "-and foreign entities to provide you with a better understanding of when and how to utilize them."
            , "If I get disconnected at any point during this training, please wait patiently inside this room."
            , "If I or my replacement does not come within 10 minutes, head back to HQ."
            , "When responding to me, please reply with ""Yes/No " . currentRank . ", " . myName . """."
            , "Do you have any questions before we dive in?"
            , "QUESTION_BREAK"
            , "There are many different complaint forms with different purposes that all personnel can utilize."
            , "The form that you will utilize will depend on the situation that has occurred or those involved."
            , "In Procedure 4, you will find all available forms that both personnel and foreign entities may use."
            , "You will also find general information and important notes regarding each complaint form."
            , "In this training session, we will be going through all forms aside from the-"
            , "- Discipline Report Form (DRF), as this is a form utilized only by Commissioned Officers."
            , "Do you have any questions?"
            , "QUESTION_BREAK"
            , "The Action Request Form (ARF) is the most common complaint form."
            , "This form is used by personnel to report other personnel who may be breaching regulations."
            , "Examples include, but are not limited to, bullying, harassment, disrespect and breaching OPSEC."
            , "There are a few important notes that you need to be aware of before filing an ARF, which include:"
            , "- Filing an ARF should be the last resort."
            , "- If it is a minor offense, you should approach an Officer before filing an ARF."
            , "- Your complaint will be dismissed if found to be frivolous."
            , "- If the member is a selectee, you must notify an OMP AD or above."
            , "- You may contact OJSIG with any questions or concerns."
            , "- If the offense relates to Discord Voice, you must inform the JSIG, the USD I&S and the NSA."
            , "- Any matters involving personal identifiable information (PII) are to be directed only to the NSA."
            , "Any questions about the ARF requirements and restrictions outlined?"
            , "QUESTION_BREAK"
            , "To submit an ARF, you must go onto the PTS at habbousdf.com/pts"
            , "From there, you select ""Request Action"", clearly indicated by a big yellow box."
            , "This will lead to a drop-down menu, where you will select ""Action Request Form (ARF)""."
            , "You will then complete the ARF according to the headings indicated, such as a full detailed-"
            , "-description of the incident, witnesses, screenshot evidence, etc…"
            , "Do you have any questions about the ARF submission process on the PTS?"
            , "QUESTION_BREAK"
            , "The High Profile Action Request Form (HPARF) is used by all personnel to report any JSD+ or OJSIG-"
            , "-member for breaching any of USDF's regulations."
            , "If you wish to report a member of NSC, the complaint form will be sent only to the DepSecDef."
            , "To submit a HPARF, you must follow the previous steps to look for the ARF on the PTS-"
            , "-and tick on the HPARF option to report a member of OJSIG or JSD+."
            , "You will then complete the HPARF accordingly based on the headings indicated, similar to what you-"
            , "-would do in an Action Request Form."
            , "Do you have any questions about the HPARF?"
            , "QUESTION_BREAK"
            , "The Punishment Appeal Form (PAF) is a form utilized by personnel to appeal disciplinary action-"
            , "-that personnel feel are unfair, such as demerits, demotions, discharges, promotion locks etc."
            , "Personnel have 7 days after receiving a punishment to submit a PAF."
            , "Personnel cannot file a PAF on behalf of another member, unless agreed upon with the JAG or JAs."
            , "For further information about PAFs, you may contact a member of OJAG."
            , "To file a PAF, it must be done through the PTS, similar to an ARF."
            , "Any questions about the use of PAF forms or requirements?"
            , "QUESTION_BREAK"
            , "Guest Report Forms (GRF) are utilized by personnel to report members that are breaching regulations-"
            , "-who hold VIP access or are temporary guests authorized by an Officer O7 or above, DIRSA or USD I&S."
            , "To submit a GRF, you would head to the ""Request Action"" section on the PTS-"
            , "-and select the ""Guest Report Form (GRF)"" option."
            , "From there, you would fill in the details of the GRF according to the headers, similar to what-"
            , "-you would do in an Action Request Form."
            , "Any questions about the GRF form?"
            , "QUESTION_BREAK"
            , "Foreign Complaint Form (FCF) is used both by personnel and foreign entities."
            , "This form is used to report incidents involving misconduct committed by a foreign entity toward-"
            , "-USDF personnel or vice versa."
            , "The FCF can also be found under the ""Request Action"" section on the PTS by selecting the-"
            , "-""Foreign Complaint Form (FCF)"" option."
            , "You would also fill out all the details according to the headers presented to you."
            , "It's critically important that you provide significant detail, to assist in resolving the situation."
            , "If you have any doubts about the FCF, please approach the OISA ADs or the DIRSA."
            , "Do you have any questions about foreign complaint procedures or the FCF process?"
            , "QUESTION_BREAK"
            , "The Whistleblower Protection Act is a procedure designed to protect individuals that wish to report-"
            , "-or provide information regarding wrongdoings within USDF, from any form of disciplinary action."
            , "Submitted reports are classified and protected by Operational Security (OPSEC)."
            , "Reports are anonymous and will be subject to severe scrutiny."
            , "For more information, please visit Procedure 7: Whistleblower Protection Act on the forums."
            , "Do you have any questions about whistleblower protections or Procedure 7?"
            , "QUESTION_BREAK"
            , "Operational Security (OPSEC) is a classification system that protects confidential information-"
            , "-in a tier system that is based on the sensitivity of the information-"
            , "-and its threat to our national security."
            , "Information is placed into 5 classes; SCI, Top Secret, Secret, Confidential and Unclassified."
            , "Each classification of OPSEC has a clearance system, that dictates-"
            , "-who is able to access its information."
            , "Most information shared privately between office and branch command teams and working groups is-"
            , "-considered OPSEC and should not be shared with members outside of those groups."
            , "For further information, please visit Regulation 11: Intelligence and Classification on the forums."
            , "Any questions about OPSEC classifications or the five-tier system?"
            , "QUESTION_BREAK"
            , "That concludes our training!"
            , "Congratulations. You have now completed FEAT {A}! :D"
            , "FEAT_COMPLETION_CHECK"
            , "I am now adding your name to the MPTS. Please wait patiently!"
            , "MPTS_POSTING"
            , "All done! You are dismissed, let's head back to HQ! ^^"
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
    ToolTip, Starting FEAT {A} autotyper... F1-F4 for speed`, F9 to pause`, F10 to reset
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
            MsgBox, 4, FEAT Completion Check, Does the trainee have FEATs {D} and {N} in their motto?`n`nClick YES if they have both {D} and {N}`nClick NO if they don't have both
            IfMsgBox Yes
            {
                currentlyTyping := true
                SendRaw, Please remove FEAT {D} and {N} and replace it with {?}.
                Send, +{Enter}
                currentlyTyping := false
            }
            else
            {
                currentlyTyping := true
                SendRaw, Please add {A} to your motto.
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
            ToolTip, Post names on MPTS`, Format: FEAT {A} Rank - Name [Trainer] DD MMM YY`, Press F8 when complete.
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