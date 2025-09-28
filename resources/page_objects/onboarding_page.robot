*** Settings ***
Resource    ../common.robot

*** Variables ***
# Onboarding Screen Elements
${ONBOARDING_TITLE}            accessibility_id=Welcome to NoteAI
${ONBOARDING_SUBTITLE}         accessibility_id=Your AI-powered note assistant
${NEXT_BUTTON}                 accessibility_id=Next
${SKIP_BUTTON}                 accessibility_id=Skip
${DONE_BUTTON}                 accessibility_id=Done

# Permission Screens
${NOTIFICATION_PERMISSION}     accessibility_id=Enable Notifications
${MICROPHONE_PERMISSION}       accessibility_id=Enable Microphone
${ALLOW_BUTTON}                accessibility_id=Allow
${DONT_ALLOW_BUTTON}           accessibility_id=Don't Allow

# Onboarding Steps
${STEP_1_TITLE}                accessibility_id=Record Audio Notes
${STEP_2_TITLE}                accessibility_id=AI-Powered Transcription
${STEP_3_TITLE}                accessibility_id=Smart Organization

*** Keywords ***
Verify Onboarding Started
    [Documentation]    Verify onboarding has started
    Wait Until Element Is Visible    ${ONBOARDING_TITLE}    ${TIMEOUT}

Navigate Through Onboarding Steps
    [Documentation]    Navigate through all onboarding steps
    # Step 1 - Record Audio Notes
    Wait Until Element Is Visible    ${STEP_1_TITLE}    ${TIMEOUT}
    Wait And Click Element    ${NEXT_BUTTON}
    
    # Step 2 - AI-Powered Transcription  
    Wait Until Element Is Visible    ${STEP_2_TITLE}    ${TIMEOUT}
    Wait And Click Element    ${NEXT_BUTTON}
    
    # Step 3 - Smart Organization
    Wait Until Element Is Visible    ${STEP_3_TITLE}    ${TIMEOUT}
    Wait And Click Element    ${NEXT_BUTTON}

Handle Permissions
    [Documentation]    Handle permission requests during onboarding
    # Handle notification permission if it appears
    ${notification_visible}=    Run Keyword And Return Status    
    ...    Element Should Be Visible    ${NOTIFICATION_PERMISSION}
    Run Keyword If    ${notification_visible}    Click Element    ${ALLOW_BUTTON}
    
    # Handle microphone permission if it appears
    ${microphone_visible}=    Run Keyword And Return Status    
    ...    Element Should Be Visible    ${MICROPHONE_PERMISSION}  
    Run Keyword If    ${microphone_visible}    Click Element    ${ALLOW_BUTTON}

Complete Onboarding
    [Documentation]    Complete the onboarding process
    Navigate Through Onboarding Steps
    Handle Permissions
    Wait And Click Element    ${DONE_BUTTON}

Skip Onboarding
    [Documentation]    Skip the onboarding process
    Wait And Click Element    ${SKIP_BUTTON}
