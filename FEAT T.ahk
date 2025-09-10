; FEAT T - Advanced Recruitment & Transfers AutoTyper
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

; Random hilarious reporting instructions
reportInstructions := ["Go count all the pixels in the lobby and report back with exact numbers."
                     , "I need you to find out why the teleporters make that weird noise when we use them."
                     , "Please investigate reports of a ghost in the supply closet. Take a flashlight."
                     , "Go teach the new recruits how to march in perfect synchronization to elevator music."
                     , "I need you to organize all the furniture in HQ by height, smallest to tallest."
                     , "Find out who keeps leaving coffee stains on the important documents."
                     , "Go practice your saluting technique in the mirror for exactly 23 minutes."
                     , "I need a detailed report on the aerodynamics of paper airplanes in the office."
                     , "Please determine the optimal angle for hanging motivational posters."
                     , "Go interview each chair in the waiting area about their comfort levels."
                     , "I need you to calculate how many steps it takes to walk around HQ exactly 7 times."
                     , "Find out if the vending machine has developed sentience yet."
                     , "Go create a detailed map of every dust bunny location in the building."
                     , "I need you to test which elevator button makes the most satisfying sound."
                     , "Please conduct a full investigation into why staplers always go missing."
                     , "Go time how long it takes for someone to notice if you walk backwards all day."
                     , "I need a comprehensive study on the migration patterns of office supplies."
                     , "Find out who keeps adjusting the thermostat and bring them to justice."
                     , "Go teach the security cameras proper posture and presentation skills."
                     , "I need you to determine the exact number of ceiling tiles in the building."
                     , "Please investigate whether the water cooler is spreading gossip about personnel."
                     , "Go organize the supply closet by color, texture, and emotional significance."
                     , "I need a detailed analysis of which bathroom has the best acoustics."
                     , "Find out why the printers always know when we're in a hurry."
                     , "Go conduct quality control testing on all the door handles for squeakiness."
                     , "I need you to create a motivational speech for my next meeting."
                     , "Please determine if the office plants are plotting against us."
                     , "Go test the echo quality in every corner of the building."
                     , "I need you to find out who keeps rearranging the parking cones outside."
                     , "Please conduct a thorough inspection of all shadows for suspicious activity."
                     , "Go teach the elevator proper elevator etiquette and small talk skills."
                     , "I need a report on whether the coffee maker has anger management issues."
                     , "Find out which light switch controls the mysterious lights on the 42nd floor."
                     , "Go practice your best military march while humming the national anthem."
                     , "I need you to look into why letters can be uppercased but numbers can't."
                     , "Please investigate whether the security desk is actually secure or just pretending."
                     , "Go count how many times the word 'the' appears in our training manual."
                     , "I need you to find the source of that mysterious beeping sound from last Tuesday."
                     , "Please determine the optimal formation for arranging rubber ducks in combat."
                     , "Go interview the trash cans about their job satisfaction levels."
                     , "I need a detailed report on the philosophical implications of our filing system."
                     , "Find out why the photocopier only jams when VIPs are visiting."
                     , "Go practice your best robot impression, the new automated security system needs a voice."
                     , "I need you to determine which pen writes the most patriotically."
                     , "Please investigate reports of a rogue stapler forming its own militia."
                     , "Go teach the new surveillance system how to wave back at people."
                     , "I need you to find out who keeps moving the 'Wet Floor' signs for fun."
                     , "Please conduct a survey on whether the computers prefer Windows or doors."
                     , "Go organize all paperwork by how much it rustles when you shake it."
                     , "I need a comprehensive study on the effectiveness of our 'Do Not Disturb' signs."]

; Training script lines
textLines := ["COLOR_CHANGE_GREEN"
            , "I will now be hosting FEAT {T} - Advanced Recruitment & Transfers."
            , "Please do not line up until instructed."
            , "This FEAT is for those ranked E3 and above."
            , "This FEAT will take approximately 15 - 20 minutes."
            , "If you do not have this FEAT, you are encouraged to attend."
            , "If you are E3+ and do not have T, or & in your FEAT stack, please line up in front of me now!"
            , "FEAT_REQUEST_BREAK"
            , "Please head through the tele and wait for me in the FEAT hallway."
            , "RELOCATION_BREAK"
            , "COLOR_CHANGE_BLUE"
            , "Welcome to FEAT {T} - Advanced Recruitment & Transfers."
            , "Since this serves as an actual training, please do not talk unless instructed."
            , "If I get disconnected at any point during this training please wait patiently inside this room."
            , "If I or my replacement does not come within 10 minutes, head back to HQ."
            , "It is essential that you are aware of our transfer policy so you can assist transferees correctly."
            , "This training will cover external and internal transfer policies and expand on recruitment."
            , "When responding to me please reply with ""Yes/No " . currentRank . ", " . myName . """."
            , "Do you have any questions before we begin?"
            , "QUESTION_BREAK"
            , "Good. Let's start with external transfers."
            , "Currently, USDF accepts transfers from militaries and agencies."
            , "The Office of Manpower and Personnel (OMP) is in charge of these transfers."
            , "When someone enters HQ and asks for a transfer you are to do the following:"
            , "1. Find them a member of OMP who can assist in their transfer -"
            , "and direct them to the Transfer Desk, the desk next to the entrance."
            , "OMP will then be able to conduct an instant transfer."
            , "Please note: Only members of OMP may fill the Transfer Desk."
            , "2. If OMP are unavailable, instruct them to visit the PTS website where -"
            , "they can apply for a transfer. The link to the website is: pts.habbousdf.com"
            , "Tell them to click on the icon on the left which has two opposite arrows."
            , "Additionally, you may see former USDF members seeking OMP for reinstatement."
            , "A reinstatement is the process of returning to USDF after posting a resignation."
            , "The same steps can be followed when processing a reinstatement."
            , "Do you have any questions about external transfers?"
            , "QUESTION_BREAK"
            , "Alright. Let me explain branch transfers."
            , "Branch Transfer is the process of transferring branches within USDF."
            , "Branch transfers may only be within the same rank group."
            , "For example, an E8 (SNCO) in the Marines wanting to switch to the Navy, -"
            , "must find an E7-E9 (SNCO) in the Navy to switch with."
            , "If you are unable to find a replacement, an OMP member will place -"
            , "you on a waiting list for a replacement."
            , "In order to transfer without replacement, you need to consult your Branch Chief."
            , "Very rarely will branch transfers be approved without replacement."
            , "Do you have any questions regarding branch transfers?"
            , "QUESTION_BREAK"
            , "Good. Moving on to re-enlistment procedures."
            , "Personnel who have received an Honorable Discharge (HD) or have been -"
            , "discharged for going AWOL may return to the USDF through re-enlisting."
            , "If someone wishes to re-enlist, you can follow the same procedure -"
            , "as recruits and have them go through IRDT as usual."
            , "Please note that E4+ personnel may be eligible for reinstatement as well, so if -"
            , "this is the case and they want to reinstate, please refer them to OMP for assistance."
            , "Do you have any questions about re-enlistment?"
            , "QUESTION_BREAK"
            , "Alright. Now let's cover reporting procedures."
            , "Before returning to the HQ, it is imperative that you know how to report."
            , "An Officer will call the HQ or front row to Attention, then call on you to ""Report""."
            , "When you are called to report, you must first of all, drop any hand items you are holding."
            , "Then walk up to the officer and salute by typing ""o/"" or clicking 'wave'."
            , "If the person calling you to report is not an Officer, you do not salute."
            , "Once the officer has returned the salute, you must then say: ""Reporting as Ordered, Sir/Ma'am!"""
            , "The officer will then give you instructions, then say ""Dismissed!"" when they are finished."
            , "You must then say ""Sir!"" or ""Ma'am!"" depending on their gender, then exchange a salute again."
            , "Do note that if they are not an Officer or Warrant officer, you must address them by their -"
            , "rank, instead of Sir/Ma'am."
            , "Once both you and the Officer have finished exchanging salutes, -"
            , "you must then return to your spot at attention."
            , "Do you have any questions before we practice reporting?"
            , "QUESTION_BREAK"
            , "Good. Let's practice reporting procedures."
            , "I am now a CWO1, let's try a report."
            , "COLOR_CHANGE_RED"
            , "ATTENTION!"
            , "COLOR_CHANGE_WHITE"
            , "" . TraineeRank . " " . Trainee . ", report!"
            , "REPORT_PRACTICE_MONITOR"
            , "INSTRUCTOR_INPUT_BREAK"
            , "Dismissed!"
            , "COLOR_CHANGE_RED"
            , "At ease!"
            , "COLOR_CHANGE_WHITE"
            , "I am now a Colonel, let's try another report."
            , "COLOR_CHANGE_RED"
            , "ATTENTION!"
            , "COLOR_CHANGE_WHITE"
            , "" . TraineeRank . " " . Trainee . ", report!"
            , "REPORT_PRACTICE_MONITOR_CO"
            , "INSTRUCTOR_INPUT_BREAK"
            , "Dismissed!"
            , "COLOR_CHANGE_RED"
            , "At ease!"
            , "COLOR_CHANGE_WHITE"
            , "REPORT_PRACTICE_COMPLETE"
            , "Great job!"
            , "Congratulations, you have completed FEAT {T}!"
            , "FEAT_COMPLETION_CHECK"
            , "I am now going to document this training, please wait until dismissed."
            , "MPTS_POSTING"
            , "You are now dismissed!"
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

; F5 - Random hilarious instruction (only works during INSTRUCTOR_INPUT_BREAK)
F5::
    if (currentLine > 1 && textLines[currentLine-1] = "INSTRUCTOR_INPUT_BREAK") {
        Random, randomIndex, 1, % reportInstructions.Length()
        randomInstruction := reportInstructions[randomIndex]
        SendRaw, %randomInstruction%
        Send, +{Enter}
        ToolTip, Random instruction sent! Press F8 to continue.
        SetTimer, RemoveToolTip, 2000
    }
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
    ToolTip, Starting FEAT {T} autotyper... F1-F4 for speed`, F9 to pause`, F10 to reset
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

        else if (currentText = "COLOR_CHANGE_RED") {
            ToolTip, CHANGE TEXT COLOR TO RED before continuing`, (ATTENTION and At Ease use red text)`, Press F8 when text color is set to RED
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "COLOR_CHANGE_WHITE") {
            ToolTip, CHANGE TEXT COLOR TO WHITE before continuing`, (Report and Dismissed use white text)`, Press F8 when text color is set to WHITE
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "INSTRUCTOR_INPUT_BREAK") {
            ToolTip, Now type your own instruction OR press F5 for random hilarious instruction`, Press F8 when you've finished giving instructions
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "REPORT_PRACTICE_MONITOR") {
            ToolTip, Check if they:`, 1. Drop hand items`, 2. DO NOT salute (WO = no saluting)`, 3. Say ""Reporting as Ordered CWO1!""`, Give corrections if needed`, Press F8 to dismiss them
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "REPORT_PRACTICE_MONITOR_CO") {
            ToolTip, Check if they:`, 1. Drop hand items`, 2. Salute (CO = they MUST salute you)`, 3. Say ""Reporting as Ordered Sir/Ma'am!""`, Give corrections if needed`, Press F8 to dismiss them
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }

        else if (currentText = "REPORT_PRACTICE_COMPLETE") {
            ToolTip, Wait for everyone to take a seat before continuing`, Press F8 when ready
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "FEAT_COMPLETION_CHECK") {
            MsgBox, 4, FEAT Completion Check, Does the trainee have FEATs {R}, {J}, {G} and {H} in their motto?`n`nClick YES if they have all four {R}, {J}, {G}, {H}`nClick NO if they don't have all four
            IfMsgBox Yes
            {
                currentlyTyping := true
                SendRaw, Please delete {R}, {J}, {G} and {H} from your stack and replace it with the symbol {&}.
                Send, +{Enter}
                currentlyTyping := false
            }
            else
            {
                currentlyTyping := true
                SendRaw, Please add {T} to your stack.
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
            ToolTip, Post names on MPTS`, Format: FEAT {T} Rank - Name [Trainer] DD MMM YY`, Press F8 when complete.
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
        
        ; Only execute this block for actual text lines (not command breaks)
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
            if (nextText = "QUESTION_BREAK" || nextText = "RELOCATION_BREAK" || nextText = "FEAT_REQUEST_BREAK" || nextText = "COLOR_CHANGE_GREEN" || nextText = "COLOR_CHANGE_BLUE" || nextText = "FEAT_COMPLETION_CHECK" || nextText = "MPTS_POSTING" || nextText = "HQ_COMMAND" || nextText = "REPORT_PRACTICE_MONITOR" || nextText = "REPORT_PRACTICE_COMPLETE" || nextText = "COLOR_CHANGE_RED" || nextText = "COLOR_CHANGE_WHITE" || nextText = "INSTRUCTOR_INPUT_BREAK" || nextText = "REPORT_PRACTICE_MONITOR_CO") {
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