; IRDT Training AutoTyper for Habbo
; F8 to start/resume typing
; F9 to pause/stop typing
; F10 to reset to beginning

#Include RankName.ahk
#Persistent
#NoEnv
#SingleInstance Force
SendMode Input
SetBatchLines -1

; Variables
typing := false
paused := false
currentLine := 1
typingDelay := 0
lineDelay := 8000
currentlyTyping := false

; === Training script lines ===
lines := []
lines.Push("Welcome to the United States Defense Force, Recruit " . trainee . "!")
lines.Push("Over the next 15-20 mins I will conduct your introduction to USDF!")
lines.Push("Please do not talk or move unless I instruct you to do so.")
lines.Push("If I get disconnected at any point during this training, please wait patiently inside this room.")
lines.Push("If I or my replacement does not come within 10 minutes, please head back to HQ.")
lines.Push("During this training, you will discover what you can do in the biggest military in Habbo,")
lines.Push("which is home to 400+ habbo users from all around the world!")
lines.Push("Before we start let me introduce myself, I am your instructor for today, " . currentRank . " " . myName . ".")
lines.Push("During this training you can just respond to me with Yes/No, " . currentRank . ".")
lines.Push("Before we get into the training, do you have any questions?")
lines.Push("QUESTION_BREAK")
lines.Push("Okay, let's begin!")
lines.Push("While working at USDF, it's important to follow some very basic rules:")
lines.Push("1. Obey the Habbo way - such as no swearing or bullying.")
lines.Push("2. Do not self-promote or work at another military or agency (roleplay is OK).")
lines.Push("3. If you need to step away from Habbo, use the AFK row via the Red Doormats.")
lines.Push("4. Have fun! :D")
lines.Push("You need to log in every 14 days to stay active, or you'll be marked as Absent Without Leave (AWOL).")
lines.Push("This means that you'd have to re-enlist when you next visit Headquarters.")
lines.Push("If you need more than 14 days off, please ask someone in HQ for assistance!")
lines.Push("Do you have any questions about required activity?")
lines.Push("QUESTION_BREAK")
lines.Push("Great, moving right along then!")
lines.Push("As a new member of USDF, your primary job for now is to help others to join USDF!")
lines.Push("It's important to welcome guests that enter the room and see if they need assistance.")
lines.Push("When someone sits at your desk, follow these steps:")
lines.Push("1. Ask them if they would like to join USDF")
lines.Push("2.(If they don't want to join) Let them know they are welcome to hang out in the lobby!")
lines.Push("(If they do want to join), ask them what branch they would like to join")
lines.Push("Then, have them change their motto to [US Navy], [US Marines], [US Army], or [US Air Force]")
lines.Push("3. Have them join and favorite the USDF Supporters Badge (The one with 3 red hearts that you have!)")
lines.Push("4. Ensure they have regulated hair and accessories. (If you arn't sure, whisper someone and ask!)")
lines.Push("(A rule of thumb for this, if nobody else is wearing it, it's likely not allowed.)")
lines.Push("5. Tell them to go line up at the sentry for training. (Sentry is the person that let you into HQ!)")
lines.Push("Also let them know their training should begin within 5 mins.")
lines.Push("Do you have any questions about helping others join?")
lines.Push("QUESTION_BREAK")
lines.Push("Okay, moving on!")
lines.Push("Now let's go over terms you will hear while in our headquarters, here are some:")
lines.Push("FTF or 'Fill the Front' - this means to find an empty seat in the front row and start recruiting.")
lines.Push("AFK - When you are AFK you are required to go to the AFK area (not the rest & relax area).")
lines.Push("Stand at ease - allows you to speak at attention, but you must remain standing.")
lines.Push("Info Desk - the desk on the left of the working floor in HQ, here you can ask-")
lines.Push("-any questions you might have.")
lines.Push("Duty Desk Operator or DDO - desk located within the center of HQ.")
lines.Push("Personnel who man the DDO ensure that HQ runs efficiently!")
lines.Push("You can also request additional training to the Duty Desk Operator.")
lines.Push("Feel free to whisper to them and see what trainings you can do!")
lines.Push("Each branch has a specific 'battle-cry' used to show support or to motivate others.")
lines.Push("OOH RAH for Marines, HOOAH for Army, HUAH for Air Force, and HOOYAH for Navy!")
lines.Push("Do you have any questions about the terms i've mentioned?")
lines.Push("QUESTION_BREAK")
lines.Push("Alright!")
lines.Push("Throughout your time at USDF, you will have the opportunity to attend more-")
lines.Push("-informative training sessions to help you learn and progress as a member of USDF.")
lines.Push("We call these training sessions 'FEATs' or 'Further Education and Training'.")
lines.Push("Completing these trainings will not only teach you about USDF but will also open up-")
lines.Push("- more opportunities and responsibilities as you progress in USDF!")
lines.Push("You may request FEATs from the DDO by whispering to them which FEAT you're eligible to take.")
lines.Push("If you are unsure which FEATs you can take, you can ask the Information Desk found in HQ.")
lines.Push("FEATs will always be announced in HQ in green-colored bubbles, so make sure you're paying attention!")
lines.Push("Any questions about FEATs?")
lines.Push("QUESTION_BREAK")
lines.Push("Okay, moving onto Attentions!")
lines.Push("One of the most important procedures in HQ is the 'Attention Procedure'")
lines.Push("If you see someone shouting 'ATTENTION' or 'ATTENTION ON DECK' in red text, you must-")
lines.Push("-immediately stand in front of or behind your chair and do not move or speak at all!")
lines.Push("If you were not at the front row when attention is called - do not join in as this is disruptive!")
lines.Push("When you see 'AT EASE', 'AS YOU WERE' or 'CARRY ON', you may sit down and resume your duties.")
lines.Push("Do you have any questions before we practice attentions?")
lines.Push("QUESTION_BREAK")
lines.Push("Alrighty, let's practice!")
lines.Push("ATTENTION_PRACTICE_SETUP")
lines.Push("COLOR_CHANGE_RED")
lines.Push("ATTENTION!")
lines.Push("QUESTION_BREAK")
lines.Push("AS YOU WERE!")
lines.Push("COLOR_CHANGE_WHITE")
lines.Push("Let's try another one!")
lines.Push("COLOR_CHANGE_RED")
lines.Push("ATTENTION!")
lines.Push("QUESTION_BREAK")
lines.Push("CARRY ON!")
lines.Push("COLOR_CHANGE_WHITE")
lines.Push("Now let's practice ATTENTION ON DECK.")
lines.Push("COLOR_CHANGE_RED")
lines.Push("ATTENTION ON DECK!")
lines.Push("QUESTION_BREAK")
lines.Push("AT EASE!")
lines.Push("COLOR_CHANGE_WHITE")
lines.Push("ATTENTION_PRACTICE_COMPLETE")
lines.Push("Great Job Recruit " . trainee . "!")
lines.Push("Now, moving on to progression here in USDF!")
lines.Push("USDF is a close community and there are many different activities you can partake in.")
lines.Push("At E4 (rank 4), you will be able to join offices that allow you to complete various duties-")
lines.Push("-such as trainings, foreign affairs, investigations, and more!")
lines.Push("(To learn more about offices, be sure to attend FEAT {U} at E4!)")
lines.Push("At E5 (rank 5), you will be able to join extracurricular teams such as our-")
lines.Push("-football team, the Titans, and our military drill team, known as JDT.")
lines.Push("Don't worry about not being a high enough rank yet for these things!")
lines.Push("After graduating from this training, your promotions are very easy to earn.")
lines.Push("You can earn a promotion to E2 by working hard or completing FEAT {R} Recruitment Supervisor.")
lines.Push("Additionally, you may receive promotions for good activity and attending FEATs!")
lines.Push("Progressing is an essential component in USDF, failure to get a promotion within 21 days-")
lines.Push("-can lead to an Honorable Discharge - this is called Promotion Time Out (PTO).")
lines.Push("Do take note that PTO only applies within the Enlisted paygrade (E1-E3)")
lines.Push("such as yourself, after you complete this training.")
lines.Push("Should you find any concerns about feeling overlooked, please seek assistance!")
lines.Push("You can speak to whoever is at the Info Desk, Duty Desk or myself!")
lines.Push("Do you have any questions about how you advance in USDF?")
lines.Push("QUESTION_BREAK")
lines.Push("Okay! We're just about done, bare with me!")
lines.Push("Coins are given out for dedication and hard work in HQ. Regular pay starts at E4 (rank 4).")
lines.Push("Regular pay is given out based on performance at the end of each month.")
lines.Push("Random pay is sometimes given out in the headquarters to those who are active!")
lines.Push("Games are regularly hosted in our headquarters with opportunities to win prizes-")
lines.Push("-such as Habbo coins and items!")
lines.Push("Do you have any final questions?")
lines.Push("QUESTION_BREAK")
lines.Push("Awesome!")
lines.Push("Congratulations! You have passed IRDT!")
lines.Push("Remember to uphold USDF's core values of Honor, Courage and Commitment")
lines.Push("Before we wrap up, you do have the option to switch branches!")
lines.Push("Currently, our Navy branch is looking for more personnel.")
lines.Push("Changing branches will show great integrity and willingness to contribute!")
lines.Push("Would you be interested in switching to this branch, or another branch within USDF?")
lines.Push("BRANCH_SWITCH_BREAK")
lines.Push("Lastly, you will need your uniform, please double click the mannequin in the walkway below-")
lines.Push("-this will give you the correct uniform.")
lines.Push("UNIFORM_BREAK")
lines.Push("I am now going to document this training, please stay seated, i'll just be a minute!")
lines.Push("MPTS_POSTING")
lines.Push("In a minute we will head back to HQ, after you enter HQ, you can favorite it by clicking the '<'")
lines.Push("button on the bottom left of the Habbo window, select Settings, and then click the little heart.")
lines.Push("You can also set it as your homeroom by clicking the little house.")
lines.Push("It's important to favorite it, it'll make the HQ easier to find in the future!")
lines.Push("Do you have any final questions before we finish?")
lines.Push("QUESTION_BREAK")
lines.Push("Alright, let's head back now and once again, welcome to USDF! :D Dismissed!")
lines.Push("HQ_COMMAND")

; F8 - Start/Resume typing
F8::
    if (!typing) {
        typing := true
        paused := false
        Gosub, StartTyping
    } else if (paused) {
        paused := false
        ToolTip, Resumed typing...
        SetTimer, RemoveToolTip, 500
    }
return

; F9 - Pause typing
F9::
    if (typing) {
        if (currentlyTyping) {
            paused := true
            ToolTip, Will pause after current message completes...
            SetTimer, RemoveToolTip, 1000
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
    SetTimer, RemoveToolTip, 500
return

StartTyping:
    ToolTip, Starting IRDT autotyper... Press F9 to pause`, F10 to reset
    SetTimer, RemoveToolTip, 1000
    
    Loop {
        if (!typing) {
            break
        }
        
        if (paused) {
            typing := false
            ToolTip, Typing paused. Press F8 to resume or F10 to reset.
            SetTimer, RemoveToolTip, 1500
            break
        }
        
        if (currentLine > lines.Length()) {
            typing := false
            ToolTip, Training complete!
            SetTimer, RemoveToolTip, 5000
            break
        }
        
        currentText := lines[currentLine]
        
        if (currentText = "QUESTION_BREAK") {
            ToolTip, Wait for response Yes/No <RANK`, NAME>`, Press F8 to continue after they respond.
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "ATTENTION_PRACTICE_SETUP") {
            ToolTip, Stand up and get ready to practice attention procedures`, Press F8 when ready to start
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
            ToolTip, CHANGE TEXT COLOR TO WHITE before continuing`, (Regular text uses white)`, Press F8 when text color is set to WHITE
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "ATTENTION_PRACTICE_COMPLETE") {
            ToolTip, Wait for trainee to sit down after attention practice`, Press F8 when ready to continue
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "BRANCH_SWITCH_BREAK") {
            MsgBox, 4, Branch Switch Check, Does the trainee want to switch branches?`n`nClick YES if they want to switch`nClick NO if they want to stay in current branch
            IfMsgBox Yes
            {
                ; Second message box for Army/Navy vs Marines/Air Force
                MsgBox, 4, Branch Selection - Step 1, Which branch category?`n`nClick YES for Army/Navy`nClick NO for Marines/Air Force
                IfMsgBox Yes
                {
                    ; Third message box for Army vs Navy
                    MsgBox, 4, Branch Selection - Step 2, Which specific branch?`n`nClick YES for Army`nClick NO for Navy
                    IfMsgBox Yes
                    {
                        ; Army selected
                        currentlyTyping := true
                        SendRaw, Okay, please make your motto: [US Army] PVT
                        Send, +{Enter}
                        currentlyTyping := false
                    }
                    else
                    {
                        ; Navy selected
                        currentlyTyping := true
                        SendRaw, Okay, please make your motto: [US Navy] SR
                        Send, +{Enter}
                        currentlyTyping := false
                    }
                }
                else
                {
                    ; Third message box for Marines vs Air Force
                    MsgBox, 4, Branch Selection - Step 2, Which specific branch?`n`nClick YES for Marines`nClick NO for Air Force
                    IfMsgBox Yes
                    {
                        ; Marines selected
                        currentlyTyping := true
                        SendRaw, Okay, please make your motto: [US Marines] Pvt
                        Send, +{Enter}
                        currentlyTyping := false
                    }
                    else
                    {
                        ; Air Force selected
                        currentlyTyping := true
                        SendRaw, Okay, please make your motto: [US Air Force] AB
                        Send, +{Enter}
                        currentlyTyping := false
                    }
                }
            }
            ; If no branch switch wanted, no message is sent
            
            currentLine++
            
            if (typing && !paused) {
                delayRemaining := lineDelay
                while (delayRemaining > 0 && typing && !paused) {
                    sleepTime := Min(delayRemaining, 100)
                    Sleep, %sleepTime%
                    delayRemaining -= sleepTime
                }
            }
        }
        else if (currentText = "UNIFORM_BREAK") {
            ToolTip, Wait for trainee to get uniform from mannequin`, Press F8 when they have uniform
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "MPTS_POSTING") {
            ToolTip, Post recruit name on MPTS`, Format: IRDT Rank - Name [Trainer] DD MMM YY`, Press F8 when complete.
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
        else {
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
            if (currentLine <= lines.Length()) {
                nextText := lines[currentLine]
                if (nextText = "QUESTION_BREAK" || nextText = "ATTENTION_PRACTICE_SETUP" || nextText = "COLOR_CHANGE_RED" || nextText = "COLOR_CHANGE_WHITE" || nextText = "ATTENTION_PRACTICE_COMPLETE" || nextText = "BRANCH_SWITCH_BREAK" || nextText = "UNIFORM_BREAK" || nextText = "MPTS_POSTING" || nextText = "HQ_COMMAND") {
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