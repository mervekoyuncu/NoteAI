*** Settings ***
Documentation    Individual feature tests for NoteAI mobile application
...              This test suite contains separate test cases for each major feature
...              to allow for granular testing and debugging.

Resource         ../resources/common.robot
Resource         ../resources/page_objects/get_started_page.robot
Resource         ../resources/page_objects/onboarding_page.robot
Resource         ../resources/page_objects/paywall_page.robot
Resource         ../resources/page_objects/home_page.robot
Resource         ../resources/page_objects/audio_upload_page.robot
Resource         ../resources/page_objects/note_details_page.robot

Test Setup       Setup Test Environment    ${PLATFORM}
Test Teardown    Teardown Test Environment

*** Variables ***
${PLATFORM}              android
${TEST_NOTE_TITLE}       Feature Test Note
${TRANSLATION_LANGUAGE}  French

*** Test Cases ***
Test Get Started Screen Functionality
    [Documentation]    Test the Get Started screen and Terms/Privacy verification
    [Tags]    get-started    terms    privacy
    
    Verify Get Started Screen
    Click Terms Of Use
    Verify Terms Of Use Screen
    Return To Get Started Screen
    Click Privacy Policy
    Verify Privacy Policy Screen
    Return To Get Started Screen
    Log    Get Started screen functionality verified

Test Onboarding Process
    [Documentation]    Test the complete onboarding process
    [Tags]    onboarding    permissions
    
    Verify Get Started Screen
    Start Onboarding
    Verify Onboarding Started
    Navigate Through Onboarding Steps
    Handle Permissions
    Complete Onboarding
    Log    Onboarding process completed successfully

Test Paywall and Free Trial
    [Documentation]    Test paywall screen and free trial activation
    [Tags]    paywall    free-trial    subscription
    
    # Navigate through initial screens to reach paywall
    Verify Get Started Screen
    Start Onboarding
    Complete Onboarding
    
    Verify Paywall Screen
    Verify Premium Benefits
    Start Free Trial
    Handle Payment Flow
    Log    Free trial activation tested

Test Audio Note Creation
    [Documentation]    Test audio note creation functionality
    [Tags]    audio    recording    transcription
    
    # Navigate to home screen (may need to complete initial flow)
    Complete Initial App Flow
    
    Verify Home Screen
    Navigate To Audio Upload
    Verify Audio Upload Screen
    ${transcription}=    Create Audio Note End To End    record    5
    Should Not Be Empty    ${transcription}
    Log    Audio note creation tested with result: ${transcription}

Test Note Translation Feature
    [Documentation]    Test note translation functionality
    [Tags]    translation    ai-features
    
    # Create a note first
    Complete Initial App Flow
    Create Test Note
    
    Open First Note
    Verify Note Details Screen
    Translate Note    ${TRANSLATION_LANGUAGE}
    ${translation_result}=    Verify Translation Result
    Save Translation
    Should Not Be Empty    ${translation_result}
    Log    Translation feature tested: ${translation_result}

Test Quiz Generation Feature
    [Documentation]    Test quiz generation from note content
    [Tags]    quiz    ai-features    education
    
    # Create a note first
    Complete Initial App Flow
    Create Test Note With Rich Content
    
    Open First Note
    Verify Note Details Screen
    Generate Quiz    Multiple Choice    3
    ${quiz_result}=    Verify Quiz Generation Result
    Save Quiz
    Should Contain    ${quiz_result}    Question
    Log    Quiz generation tested: ${quiz_result}

Test Home Screen Navigation
    [Documentation]    Test home screen navigation and basic functionality
    [Tags]    navigation    home    ui
    
    Complete Initial App Flow
    
    Verify Home Screen
    Navigate To Settings
    Return To Home
    Verify Home Screen
    Search For Notes    test
    Return To Home
    Log    Home screen navigation tested

*** Keywords ***
Complete Initial App Flow
    [Documentation]    Complete the initial app flow to reach home screen
    Verify Get Started Screen
    Start Onboarding
    Complete Onboarding
    Start Free Trial
    Handle Payment Flow

Create Test Note
    [Documentation]    Create a simple test note
    Navigate To Audio Upload
    Record Audio Note    3
    Start Transcription
    Wait For Transcription Complete
    Save Audio Note
    Return To Home

Create Test Note With Rich Content
    [Documentation]    Create a test note with rich content for quiz generation
    Navigate To Audio Upload
    # In real implementation, this might upload a pre-recorded file
    # with educational content suitable for quiz generation
    Record Audio Note    8
    Start Transcription
    Wait For Transcription Complete
    Save Audio Note
    Return To Home
