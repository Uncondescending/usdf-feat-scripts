; FEAT U - Offices and Address Procedures AutoTyper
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
            , "I will now be hosting FEAT {U} - Offices and Address Procedures."
            , "Please do not line up until instructed."
            , "This FEAT is for those ranked E4 and above."
            , "This FEAT will take approximately 20 minutes."
            , "If you have not attended this FEAT, you are encouraged to do so now."
            , "If you are E4+ and do not have U or ! in your FEAT stack, please line up in front of me now!"
            , "FEAT_REQUEST_BREAK"
            , "Please head through the tele and wait for me in the FEAT hallway."
            , "RELOCATION_BREAK"
            , "COLOR_CHANGE_BLUE"
            , "Welcome to FEAT {U}, Offices and Address Procedures"
            , "In this FEAT, you will learn about the various offices and Address Procedures in USDF."
            , "Since this serves as an actual training, please do not talk unless asked."
            , "If I get disconnected at any point during this training please wait patiently inside this room."
            , "If I or my replacement does not come within 10 minutes head back to HQ."
            , "When responding to me please reply with ""Yes/No " . currentRank . ", " . myName . """."
            , "Do you have any questions before we begin?"
            , "QUESTION_BREAK"
            , "Good. Let's start with office overview."
            , "In USDF, offices are individual departments that are each responsible for different functions."
            , "It is important to note that you cannot be promoted beyond the pay grade of E-7 without one."
            , "If at any time you have difficulty choosing the office best suited for you-"
            , "-your Branch Command offers career counseling that can send you in the right direction."
            , "In every office there can be differences between JNCO, SNCO, WO and Officer tasks."
            , "NCOs serving in the top three enlisted grades (E-7, E-8, and E-9) are termed senior-"
            , "-non-commissioned officers, other NCO's are termed junior non-comissioned officers."
            , "Office applications can be found on the forums following: Home Page > Offices and Positions"
            , "Do you have any questions about office basics and requirements?"
            , "QUESTION_BREAK"
            , "Alright. Let me explain the first group of offices."
            , "Office of Joint Force Development (OJFD) - E4+"
            , "OJFD Personnel are responsible for the training of all recruits and NCO's at USDF."
            , "They complete regular updates on and manage all training scripts so personnel are in the loop."
            , "If you like training and helping new members, this is the place for you."
            , "Office of Public Affairs (OPA) - E4+"
            , "OPA Personnel are in charge of creating a fun atmosphere for USDF, whether it-"
            , "-be with events and games, or creating the USDF Newsletter."
            , "If you like playing games, building rooms in Habbo, and creative writing-"
            , "-this is the place for you!"
            , "Office of Manpower and Personnel (OMP) - E5+"
            , "OMP Personnel are the supervisors of all USDF personnel."
            , "They are in charge of all transfers into and within USDF, as well as updating the MPTS daily."
            , "If you like helping people and working on the forums, this is the place for you!"
            , "Do you have any questions about these first three offices?"
            , "QUESTION_BREAK"
            , "Good. Now let me cover the specialized offices and sub-offices."
            , "Office of International Security Affairs (OISA) - E5+"
            , "OISA Personnel work in close relation with the other militaries and agencies of Habbo and-"
            , "-develop a relationship between them and USDF."
            , "They make alliances, prevent wars, and represent USDF positively across the 'Agency Floor'."
            , "If you have good communication skills and enjoy making new friends-"
            , "-this is the place for you!"
            , "Joint Drill Team (JDT) - E5+"
            , "JDT Personnel performs at various parades and ceremonies."
            , "They are skilled in synchronizing with each other and are also responsible-"
            , "-for training USDF members in drill commands with FEAT {H} and FEAT {I}."
            , "JDT is not a full office, so you must already be in another office in order to apply for evaluation."
            , "Interactive Combat Simulation Division (ICSD) - E5+"
            , "ICSD is USDF's roleplaying office, where they actively train in hand-to-hand combat, -"
            , "-weaponry combat and many missions."
            , "As the USDF's only roleplaying office, they specialise in teamwork, quick decision-making-"
            , "-and overall strengthening the team feeling of the USDF."
            , "Do note this is a sub-office and you must be in another office to apply."
            , "Titans - E5+"
            , "Titans is USDF's football/soccer team, and is also another sub-office you can join."
            , "They compete against other agencies and train regularly."
            , "You are required to be in another office to apply to the team."
            , "Office of the Joint Staff Inspector General (OJSIG) - E7+"
            , "OJSIG Personnel are in charge of enforcing the rules and regulations of USDF."
            , "They hand out punishments and investigate any issues reported to them that arise."
            , "If you like policing members and investigating cases, this is the place for you."
            , "Do you have any questions about these specialized offices?"
            , "QUESTION_BREAK"
            , "Alright. Moving on to command offices."
            , "Within USDF, we also have offices restricted to higher ranks, usually known as command offices."
            , "These consist of Branch Command, OSP&C, OOT&E, and OJAG."
            , "These usually require longer applications called an Expression of Interest (EOI)."
            , "Branch Command (OCNO/OCMC/OCSA/OCSAF) - E7+"
            , "Branch Command members are considered command members of their respective branch and its council."
            , "They oversee the progress of their branch's NCO & WO Corps and organize events for engagement."
            , "Office of Strategies, Plans, & Capabilities (OSP&C) - W1+"
            , "OSP&C is responsible for the maintenance of Regulations, Trainings, and Procedures."
            , "Office of Operational Tests & Evaluations (OOT&E) - W1+"
            , "OOT&E is responsible for all exam-based FEATs in USDF, which are {L}, {W} and {O}."
            , "Office of the Judge Advocate General (OJAG) - O2+"
            , "OJAG handles all punishment appeal requests in USDF, from demerits to being discharged."
            , "They are also responsible for reviewing and giving verdicts on pardons submitted-"
            , "-for dishonorable and executive discharges."
            , "OJAG members must remain impartial in their work."
            , "To find out more about these offices, you can find their teams via Discord, or visit the Info Desk."
            , "Do you have any questions about command offices?"
            , "QUESTION_BREAK"
            , "Good. Let me explain front row duties."
            , "The welcome desk and bar are at the forefront of our HQ and is the first sight when you enter HQ,"
            , "so it is important to utilize this when trying to make a good impression on visitors and personnel."
            , "Make sure that your welcomes are warming and everyone is reached, while your bar service is-"
            , "-efficient, conversing with anyone that may take a seat so that they have someone to socialize with."
            , "Make sure that PAP is used at all times when filling these positions, showing your professionalism!"
            , "Do you have any questions about front row and hospitality duties?"
            , "QUESTION_BREAK"
            , "Alright. Now let's cover proper addressing procedures."
            , "USDF is a military organization, and as such, professionalism is always expected-"
            , "-when addressing civilians and personnel, regardless of their rank."
            , "To achieve professionalism in every interaction, we need to properly use PAP with our personnel."
            , "Always remember to use [Rank] [Name] while addressing Enlisted and NCOs."
            , "[Rank] [Name] is also required for Warrant Officers and Officers with Sir/Ma'am in the end."
            , "Let's pretend I am a Warrant officer, how would you greet me if I was a CW3 in the Army?"
            , "PAP_PRACTICE_BREAK"
            , "How would you greet me if I were a Captain in the Navy?"
            , "PAP_PRACTICE_BREAK"
            , "What about for a Non-Commissioned officer, if my rank is MSgt?"
            , "PAP_PRACTICE_BREAK"
            , "By speaking in a professional manner, you show respect for your peers-"
            , "-or for the person you are recruiting. This is vital to maintaining a positive image."
            , "Do you have any questions about proper addressing procedures?"
            , "QUESTION_BREAK"
            , "Good. Now let me explain chain of command."
            , "As it is with every office, the chain of command should be carried out and followed as so-"
            , "-from first contact to final contact:"
            , "HNCO > XO > CO > AD > Director"
            , "HNCOs are always ranked at E9 (CMDCM, SgtMaj, CSM, CCM)"
            , "XOs are always ranked at W1+ and COs are always ranked W5+"
            , "Lastly AD & Director are O2+ and O4+ respectively."
            , "This MUST be followed at all times and should rarely be skipped."
            , "There are only a few instances where this may be skipped:"
            , "- Issue is not resolvable at the current level (either your HNCO, XO, CO or AD)"
            , "- Issue is regarding the first level of command"
            , "- Issue is URGENT and requires IMMEDIATE attention (only in severe instances)"
            , "Do you understand the chain of command requirements?"
            , "QUESTION_BREAK"
            , "Good. Let me explain how to find your chain of command."
            , "If you are unfamiliar with the Chain of Command within your Office, the PTS can help you!"
            , "When opening up the PTS, you will find a button in the shape of 3 horizontal lines"
            , "This button is located on the top left of the webpage. Click on this button and click ""Personnel""."
            , "A drop-down list will appear and you can choose the ""Offices"" tab."
            , "Simply select an office, and click view! You will be able to view a detailed page -"
            , "which shows your office's Chain of Command, and who to reach out to."
            , "Do you have any questions about locating chain of command information?"
            , "QUESTION_BREAK"
            , "Alright. Here's an example of your Branch Command structure:"
            , "This is an example of who to contact within your Branch Command:"
            , "BRANCH_COMMAND_BREAK"
            , "Do you have any final questions about offices or address procedures?"
            , "QUESTION_BREAK"
            , "Excellent. That concludes the training."
            , "Congratulations, you have achieved {U}, Office and Address Procedures!"
            , "FEAT_COMPLETION_CHECK"
            , "I am now adding your name to the MPTS, please wait patiently."
            , "MPTS_POSTING"
            , "You are now dismissed!"
            , "Let's head back to HQ! ^^"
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
    ToolTip, Starting FEAT {U} autotyper... F1-F4 for speed`, F9 to pause`, F10 to reset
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
        else if (currentText = "PAP_PRACTICE_BREAK") {
            ToolTip, Wait for trainee response about proper addressing`, Press F8 to continue after they respond.
            SetTimer, RemoveToolTip, Off
            typing := false
            currentLine++
            break
        }
        else if (currentText = "BRANCH_COMMAND_BREAK") {
            ; First message box: Army/Navy vs Marines/Air Force
            MsgBox, 4, Branch Selection - Step 1, Is the trainee's branch Army or Navy?`n`nClick YES for Army/Navy`nClick NO for Marines/Air Force
            IfMsgBox Yes
            {
                ; Second message box for Army vs Navy
                MsgBox, 4, Branch Selection - Step 2, Which specific branch?`n`nClick YES for Army`nClick NO for Navy
                IfMsgBox Yes
                {
                    ; Army selected
                    currentlyTyping := true
                    SendRaw, Army: SMA > AA > CSA
                    Send, +{Enter}
                    currentlyTyping := false
                }
                else
                {
                    ; Navy selected
                    currentlyTyping := true
                    SendRaw, Navy: MCPON > NA > CNO
                    Send, +{Enter}
                    currentlyTyping := false
                }
            }
            else
            {
                ; Second message box for Marines vs Air Force
                MsgBox, 4, Branch Selection - Step 2, Which specific branch?`n`nClick YES for Marines`nClick NO for Air Force
                IfMsgBox Yes
                {
                    ; Marines selected
                    currentlyTyping := true
                    SendRaw, Marines: SgtMajMC > MA > CMC
                    Send, +{Enter}
                    currentlyTyping := false
                }
                else
                {
                    ; Air Force selected
                    currentlyTyping := true
                    SendRaw, Air Force: CMSAF > AFA > CSAF
                    Send, +{Enter}
                    currentlyTyping := false
                }
            }
            
            currentLine++
            ; Add delay after BRANCH_COMMAND_BREAK and then continue normally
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
        else if (currentText = "FEAT_COMPLETION_CHECK") {
            MsgBox, 4, FEAT Completion Check, Does the trainee have FEATs {P} and {K} in their motto?`n`nClick YES if they have both {P} and {K}`nClick NO if they don't have both
            IfMsgBox Yes
            {
                currentlyTyping := true
                SendRaw, Please delete {P} and {K} from your stack and replace it with the symbol {!}.
                Send, +{Enter}
                currentlyTyping := false
            }
            else
            {
                currentlyTyping := true
                SendRaw, Please add {U} to your stack.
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
            ToolTip, Post names on MPTS`, Format: FEAT {U} Rank - Name [Trainer] DD MMM YY`, Press F8 when complete.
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
            if (nextText = "QUESTION_BREAK" || nextText = "FEAT_REQUEST_BREAK" || nextText = "RELOCATION_BREAK" || nextText = "COLOR_CHANGE_GREEN" || nextText = "COLOR_CHANGE_BLUE" || nextText = "FEAT_COMPLETION_CHECK" || nextText = "MPTS_POSTING" || nextText = "HQ_COMMAND" || nextText = "PAP_PRACTICE_BREAK" || nextText = "BRANCH_COMMAND_BREAK") {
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