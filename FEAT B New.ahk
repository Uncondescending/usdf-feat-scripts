; FEAT {B} - Expert Trainer AutoTyper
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

; Question answers for instructor reference
q1Answer := "Ask for rights, relocate IRDT room, have other recruits go back to HQ for new IRDT."
q2Answer := "Assign the correct uniform and motto before posting the recruit on the Manual PTS."
q3Answer := "Officers."

; IRDT script opening for practical reference
irdtOpening := "Welcome to the United States Defense Force, Recruit <INSERT RECRUIT NAME>. Over the next 15-20 mins I will conduct your introduction to USDF, please do not talk nor move unless instructed. If I get disconnected at any point during this training, please wait patiently inside this room."

; Training script lines
textLines := ["COLOR_CHANGE_GREEN"
            , "I will now be hosting FEAT {B} - Expert Trainer. Please do not line up until instructed."
            , "This FEAT is for those ranked E4 and above."
            , "This FEAT will approximately take 30 - 40 minutes."
            , "If you do not have this FEAT, you are encouraged to attend."
            , "Only 2 personnel may attend at a time."
            , "Please note you MUST have forum access to attend this FEAT."
            , "If you are E4+ and do not have B or % in your FEAT stack, please line up in front of me now."
            , "FEAT_REQUEST_BREAK"
            , "Please head through the tele and wait for me in the FEAT hallway."
            , "RELOCATION_BREAK"
            , "COLOR_CHANGE_BLUE"
            , "Welcome to FEAT {B} - Expert Trainer. I will be your instructor today!"
            , "Since this serves as an actual training, please do not talk unless instructed to do so."
            , "I will be giving you tips and tricks for effective IRDT delivery, then I will be evaluating"
            , "your training capability."
            , "Achieving this FEAT will allow you to train recruits, along with allowing you to host FEATs."
            , "Please keep in mind that you are required to be in an office to host FEATs,"
            , "and you should always review the eligibility requirements laid out on the"
            , "Training: Further Education and Training (FEATs) thread on the forums."
            , "If I get disconnected at any point during this training, please wait patiently inside this room."
            , "If I or my replacement does not come within 10 minutes head back to HQ."
            , "When responding to me please reply with \"Yes/No " . currentRank . ", " . myName . "\"."
            , "Any questions before we begin?"
            , "QUESTION_BREAK"
            , "When hosting IRDT there are a few things you must remember:"
            , "To bring your recruit to the training room, stand on the White Spaceship Door and type :irdt"
            , "to teleport both of you to the training facility."
            , "Recruits must step on the mat BEFORE YOU, the trainer."
            , "If the trainer steps first, the recruit is unable to enter."
            , "Saying the command :leave will teleport you to the lobby of IRDT."
            , "Saying the command :hq after the training has finished will teleport you and the trainee to HQ."
            , "Use Non-HC blue chat bubbles when hosting training and reading out the script."
            , "During the attention procedure drills, you should stand and use red chat bubbles"
            , "as would be seen in HQ during actual attention procedures."
            , "Using proper spacing will prevent you from flooding the room and being muted."
            , "It will also allow your recruits enough time to read the information."
            , "A general rule of thumb is to wait until your avatar stops talking before sending the next line."
            , "Enlisted will make mistakes from time to time while recruiting,"
            , "idling in the front row, standing around HQ, etc. Be courteous when correcting their mistakes."
            , "You are not allowed to host more than 3 trainings for the same person within a 24 hour period."
            , "IRDT is the first major impression that recruits have of USDF, meaning"
            , "You set the standard for what they will experience while working here."
            , "Once you have finished training the recruit(s), ensure that they have the correct"
            , "uniform and motto. You can then post them onto the MPTS."
            , "Any questions about the IRDT hosting requirements?"
            , "QUESTION_BREAK"
            , "When hosting an IRDT, you are required to read the entire script."
            , "You can make small alterations to personalize it, but the content must remain intact."
            , "You must be patient and make sure that each recruit understands the training."
            , "Answer any questions they may have. If they ask a question to which you cannot answer,"
            , "tell them you will find out and will get back to them."
            , "Do not just assume that new recruits are trolls!!!"
            , "A lot of new Habbos don't know what is going on when they go through our IRDT."
            , "Many are young and giving a firm warning may correct their behavior."
            , "If after a warning, you deem them a troll, attempt to get someone with rights-"
            , "-to remove them from the room by tagging the @Officer role in the #rights-req channel-"
            , "-or relocate the remaining recruits to another cubicle by using the :leave command."
            , "If all else fails, send your recruits back to HQ and ask them to attend a new IRDT."
            , "Do you have any questions about script requirements or handling disruptions?"
            , "QUESTION_BREAK"
            , "We will now move on to the practical portion of this training!"
            , "For this practical, I want you to read out the first 4 lines of the IRDT script, as-"
            , "-though you are the trainer and I am the recruit. In order to find the script,"
            , "please navigate to the Regulations, Trainings & Procedures board -"
            , "- then Training > Script: Initial Recruitment Development and Training (IRDT)"
            , "Let me know when you are ready or if you need help finding it!"
            , "QUESTION_BREAK"
            , "You may begin when ready!"
            , "PRACTICAL_BREAK"
            , "Now I will be testing how well you have paid attention so far!"
            , "Please whisper me your answers"
            , "Q1. What steps do you take once you have deemed someone a troll?"
            , "TEST_Q1"
            , "Q2. What should you do after you finish training your recruits?"
            , "TEST_Q2"
            , "Q3. Who has room rights in the training room?"
            , "TEST_Q3"
            , "Congratulations! You have answered these questions correctly! :D"
            , "I will now make sure you understand how to post on the MPTS correctly."
            , "Please open up the forums in another tab and let me know when you are done."
            , "MPTS_BREAK1"
            , "Whilst on the forum you will find the MPTS under the PTS Threads."
            , "This is where you will post all of your new recruits and any FEAT trainings that you complete."
            , "At the top of the MPTS, you will see a post with instructions, clearly"
            , "outlining the correct layouts for IRDT, FEAT and PROMO posts."
            , "When posting on the MPTS, make sure to use the same date displayed on the forum's date and time,"
            , "which can be found on the upper right of the forum."
            , "Make sure to follow the DD/MMM/YY Format!"
            , "Please pay attention to the first post and read it before listing anything on the MPTS!"
            , "Now, please open the PTS Threads page in a new tab and inform me when you are done."
            , "MPTS_BREAK2"
            , "Here you will see a thread called FEAT {B} - MPTS posting check, do you see this?"
            , "QUESTION_BREAK"
            , "Please open this thread and read the first post, follow the instructions found there-"
            , "-and let me know when you have completed Test 1."
            , "MPTS_TEST1"
            , "Now continue with Test 2!"
            , "MPTS_TEST2"
            , "Well done, you have shown you are able to post on MPTS correctly. Please note when-"
            , "-completing a real IRDT you will post on the board named Manual PTS (PTS Threads)"
            , "(This is still under the PTS Threads area.)"
            , "Do you have any final questions about posting on the MPTS or hosting IRDT?"
            , "QUESTION_BREAK"
            , "This concludes our training!"
            , "Congratulations! You have now completed FEAT {B}! :D"
            , "FEAT_COMPLETION_CHECK"
            , "I am now adding your name to the MPTS. Please wait patiently!"
            , "MPTS_POSTING"
            , "Done! You are now dismissed!"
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
    ToolTip, Starting FEAT {B} autotyper... F1-F4 for speed`, F9 to pause`, F10 to reset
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
        else if (currentText = "PRACTICAL_BREAK") {
            MsgBox, 0, IRDT Script Opening - Instructor Reference, Expected Response:`n`n%irdtOpening%`n`nPress OK after trainee completes the practical.
            ToolTip, Wait for trainee to complete practical. Press F8 to continue after completion.
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "TEST_Q1") {
            MsgBox, 0, Question 1 - Instructor Reference, Correct Answer: %q1Answer%`n`nPress OK after trainee responds and continue when ready.
            ToolTip, Press F8 to continue when ready.
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "TEST_Q2") {
            MsgBox, 0, Question 2 - Instructor Reference, Correct Answer: %q2Answer%`n`nPress OK after trainee responds and continue when ready.
            ToolTip, Press F8 to continue when ready.
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "TEST_Q3") {
            MsgBox, 0, Question 3 - Instructor Reference, Correct Answer: %q3Answer%`n`nPress OK after trainee responds and continue when ready.
            ToolTip, Press F8 to continue when ready.
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "MPTS_BREAK1") {
            ToolTip, Wait for trainee to open forums. Press F8 to continue after they confirm.
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "MPTS_BREAK2") {
            ToolTip, Wait for trainee to open PTS Threads. Press F8 to continue after they confirm.
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "MPTS_TEST1") {
            ToolTip, Wait for Test 1 completion. Press F8 to continue after checking their work.
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "MPTS_TEST2") {
            ToolTip, Wait for Test 2 completion. Press F8 to continue after verification.
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "FEAT_COMPLETION_CHECK") {
            MsgBox, 4, FEAT Completion Check, Does the trainee have FEAT {S} in their motto?`n`nClick YES if they have {S}`nClick NO if they don't have {S}
            IfMsgBox Yes
            {
                currentlyTyping := true
                SendRaw, Please delete {S} from your motto and replace it with {%}.
                Send, +{Enter}
                currentlyTyping := false
            }
            else
            {
                currentlyTyping := true
                SendRaw, Please add {B} to your motto.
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
            ToolTip, Post names on MPTS`, Format: FEAT {B} Rank - Name [Trainer] DD MMM YY`, Press F8 when complete.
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
            if (nextText = "QUESTION_BREAK" || nextText = "FEAT_REQUEST_BREAK" || nextText = "RELOCATION_BREAK" || nextText = "COLOR_CHANGE_GREEN" || nextText = "COLOR_CHANGE_BLUE" || nextText = "PRACTICAL_BREAK" || nextText = "TEST_Q1" || nextText = "TEST_Q2" || nextText = "TEST_Q3" || nextText = "MPTS_BREAK1" || nextText = "MPTS_BREAK2" || nextText = "MPTS_TEST1" || nextText = "MPTS_TEST2" || nextText = "FEAT_COMPLETION_CHECK" || nextText = "MPTS_POSTING" || nextText = "HQ_COMMAND") {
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