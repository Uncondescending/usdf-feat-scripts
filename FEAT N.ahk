; FEAT N - HQ Management, Trolls & Raids AutoTyper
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
            , "I will now be hosting FEAT {N} - HQ Management, Trolls & Raids."
            , "Please do not line up until instructed."
            , "This FEAT is for those ranked E7 and above."
            , "This FEAT will take approximately 10 - 15 minutes."
            , "If you do not have this FEAT, you are encouraged to attend."
            , "If you are E7+ and do not have N or ? in your FEAT stack, please line up in front of me now!"
            , "FEAT_REQUEST_BREAK"
            , "Please head through the tele and wait for me in the FEAT hallway."
            , "RELOCATION_BREAK"
            , "COLOR_CHANGE_BLUE"
            , "Welcome to FEAT {N} - HQ Management, Trolls & Raids"
            , "In this FEAT, we will be going over how to handle trolls and manage raids,"
            , "and what you can do to help out in the HQ."
            , "If I get disconnected at any point during this training, please wait patiently inside this room."
            , "If I or my replacement does not come within 10 minutes, head back to HQ"
            , "When responding to me please respond with ""Yes/No " . currentRank . ", " . myName . """."
            , "Any questions before we begin?"
            , "QUESTION_BREAK"
            , "Good! We'll begin with raids."
            , "You may encounter different types of raids whilst you are active in the HQ."
            , "One of the most common types of raids is reloading and spamming,"
            , "where a group of people are continuously reloading and spamming lines in the HQ."
            , "Usually this type of raid is used to get attention and to distract our normal function,"
            , "so it is recommended to ignore the personnel who are reloading and spamming lines in the HQ."
            , "Another type of raid may involve spamming of a link,"
            , "it is very important to not visit any links that you do not trust to avoid potentially being hacked."
            , "Please note: You are also recommended to tell all personnel in HQ not to visit links they-"
            , "-do not know and make sure they are keeping themselves safe while online."
            , "Another type of raid involves advertising another military or agency."
            , "The person spamming another military or agency,-"
            , "-is trying to get you to join that other military or agency,"
            , "quite often using a false advertisement gimmick, such as offering to pay-"
            , "-X amount of coins upon joining."
            , "You are not allowed to work for any other military or agency while you are currently-"
            , "-employed at the USDF as it is considered double jobbing and desertion if you leave-"
            , "-the USDF Personnel badge, which will result in you ending up with a dishonorable discharge."
            , "Trying to advertise or bribe members to join their military is considered Poaching,"
            , "which is not allowed within the Agency Floor."
            , "Any signs of poaching should be reported towards members of OISA."
            , "During these types of raids, often times raid gates will be deployed by the active DDO,"
            , "in this case you will need to double click through one-way gates in the door in order to enter HQ."
            , "Do you have any questions about the different types of raids?"
            , "QUESTION_BREAK"
            , "Great! Now let's cover trolls."
            , "You may encounter different types of trolls while you are active in the HQ."
            , "One of the common types of trolls is people coming into the lobby and-"
            , "-sitting in front of the desk in the front row, not wanting to join,"
            , "or rushing the gates at the sentry, or disrupting either Attentions or normal HQ operations."
            , "You are advised to place all personnel who are trolling on ignore and do not have any contact-"
            , "-with the personnel who are trolling, since the people trolling are-"
            , "-seeking attention and by ignoring the trolls, you would not be giving them-"
            , "-any attention and they would likely eventually cease with trolling."
            , "The more the trolls are given attention or a reaction the longer they continue,"
            , "so showing them no attention will make them get bored and leave."
            , "Do you have any questions about identifying and handling trolls?"
            , "QUESTION_BREAK"
            , "Awesome. Let me explain proper HQ management during incidents."
            , "When you encounter a raid or a troll, the first thing you should do is remain calm."
            , "It is recommended that you put the raid or troll on ignore and do not engage with those people."
            , "This would allow our HQ functions to continue on as normal."
            , "The people raiding or trolling are trying to disrupt the normal operations of HQ,"
            , "and by placing them on ignore, it would reduce chaos."
            , "To place someone on ignore, simply click the persons habbo and click the ignore button."
            , "Make sure you do not follow any instructions that the people raiding or trolling are trying to give,"
            , "such as fake attentions."
            , "Always follow the instructions given by the Duty Desk Officer and active Officers in the HQ,"
            , "which would assist with the HQ Management during the Troll and Raid"
            , "Do you have any questions about HQ management procedures?"
            , "QUESTION_BREAK"
            , "Alrighty! Moving onto the Habbo Report Tool."
            , "People who are raiding and trolling, you can also report to Habbo Staff using the Habbo Report Tool."
            , "This can be done by clicking the ""Help"" button at the top right of the habbo window."
            , "Then you could click ""Someone is misbehaving"", then click the username(s) of the people who-"
            , "-are raiding and trolling, and then the speech text of those people,"
            , "then you could report them with the reason ""Game Disruption & Raiding""."
            , "When asked for a reason, mention they are spamming and advertising other websites."
            , "This would allow Habbo Staff to respond as quickly as possible and put those spammers on ignore-"
            , "-automatically for your habbo."
            , "Do you have any questions about using the Habbo Report Tool?"
            , "QUESTION_BREAK"
            , "Perfect! Finally, let's cover requesting HQ rights assistance."
            , "If there are no active room rights in the HQ to deal with the people trolling and raiding,"
            , "you may choose to request HQ rights using the #rights-req channel on discord,"
            , "so they may be muted, kicked or banned from the room."
            , "It is recommended that only a couple of people report the people using the room-rights-"
            , "-channel to avoid many people reporting the same thing."
            , "If for some reason the people trolling enter the recruit pen, or the IRDT room,"
            , "a kick could be requested on those channels for the people as well."
            , "Be sure to use the correct format by using the Officer tag on the room rights channel-"
            , "-when requesting for a kick in training hallways."
            , "Do you have any final questions about requesting rights assistance?"
            , "QUESTION_BREAK"
            , "Excellent! That concludes the training!"
            , "Congratulations, you have now completed FEAT {N}!"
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
    ToolTip, Starting FEAT {N} autotyper... F1-F4 for speed`, F9 to pause`, F10 to reset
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
            MsgBox, 4, FEAT Completion Check, Does the trainee have FEATs {A} and {D} in their motto?`n`nClick YES if they have both {A} and {D}`nClick NO if they don't have both
            IfMsgBox Yes
            {
                currentlyTyping := true
                SendRaw, Please delete {A} and {D} from your stack and replace it with the symbol {?}.
                Send, +{Enter}
                currentlyTyping := false
            }
            else
            {
                currentlyTyping := true
                SendRaw, Please add {N} to your stack.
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
            ToolTip, Post names on MPTS`, Format: FEAT {N} Rank - Name [Trainer] DD MMM YY`, Press F8 when complete.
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