*** Settings ***
Resource    ../common.robot

*** Variables ***
# Get Started Screen Elements
${GET_STARTED_TITLE}           accessibility_id=Get Started
${TERMS_OF_USE_LINK}           accessibility_id=Terms of Use
${PRIVACY_POLICY_LINK}         accessibility_id=Privacy Policy
${GET_STARTED_BUTTON}          accessibility_id=Get Started Button
${CONTINUE_BUTTON}             accessibility_id=Continue
${BACK_BUTTON}                 accessibility_id=Back

# Terms and Privacy Screen Elements  
${TERMS_SCREEN_TITLE}          accessibility_id=Terms of Use
${PRIVACY_SCREEN_TITLE}        accessibility_id=Privacy Policy
${CLOSE_BUTTON}                accessibility_id=Close
${ACCEPT_BUTTON}               accessibility_id=Accept

*** Keywords ***
Verify Get Started Screen
    [Documentation]    Verify the Get Started screen is displayed
    Wait Until Element Is Visible    ${GET_STARTED_TITLE}    ${TIMEOUT}
    Element Should Be Visible    ${TERMS_OF_USE_LINK}
    Element Should Be Visible    ${PRIVACY_POLICY_LINK}
    Element Should Be Visible    ${GET_STARTED_BUTTON}

Click Terms Of Use
    [Documentation]    Click on Terms of Use link
    Wait And Click Element    ${TERMS_OF_USE_LINK}

Click Privacy Policy
    [Documentation]    Click on Privacy Policy link  
    Wait And Click Element    ${PRIVACY_POLICY_LINK}

Verify Terms Of Use Screen
    [Documentation]    Verify Terms of Use screen is displayed
    Wait Until Element Is Visible    ${TERMS_SCREEN_TITLE}    ${TIMEOUT}
    Element Should Be Visible    ${CLOSE_BUTTON}

Verify Privacy Policy Screen
    [Documentation]    Verify Privacy Policy screen is displayed
    Wait Until Element Is Visible    ${PRIVACY_SCREEN_TITLE}    ${TIMEOUT}
    Element Should Be Visible    ${CLOSE_BUTTON}

Return To Get Started Screen
    [Documentation]    Navigate back to Get Started screen
    Wait And Click Element    ${BACK_BUTTON}
    Wait Until Element Is Visible    ${GET_STARTED_TITLE}    ${TIMEOUT}

Start Onboarding
    [Documentation]    Start the onboarding process
    Wait And Click Element    ${GET_STARTED_BUTTON}

Complete Terms And Privacy Verification
    [Documentation]    Complete verification of Terms and Privacy screens
    Click Terms Of Use
    Verify Terms Of Use Screen
    Return To Get Started Screen
    Click Privacy Policy  
    Verify Privacy Policy Screen
    Return To Get Started Screen
