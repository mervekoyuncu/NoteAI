*** Settings ***
Documentation    End-to-end automation test for NoteAI mobile application
...              This test suite covers the complete user journey from app launch
...              through onboarding, free trial activation, and core functionality testing.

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
${TEST_NOTE_TITLE}       Automation Test Note
${TRANSLATION_LANGUAGE}  Spanish

*** Test Cases ***
Complete NoteAI End-to-End User Journey
    [Documentation]    Execute the complete end-to-end flow for NoteAI app
    [Tags]    smoke    end-to-end    critical
    
    [Setup]    Take Screenshot With Timestamp
    
    # Step 1: Launch the app (handled by Setup Test Environment)
    Log    App launched successfully
    
    # Step 2: Verify Terms of Use and Privacy Policy screens from Get Started
    Verify Get Started Screen
    Complete Terms And Privacy Verification
    Log    Terms and Privacy verification completed
    
    # Step 3: Return to Get Started screen (already done in previous step)
    Verify Get Started Screen
    Log    Returned to Get Started screen
    
    # Step 4: Complete onboarding steps
    Start Onboarding
    Verify Onboarding Started
    Complete Onboarding
    Log    Onboarding completed successfully
    
    # Step 5: Start 3-Day Free Trial from paywall
    Verify Paywall Screen
    Start Free Trial
    Handle Payment Flow
    Verify Free Trial Started
    Log    3-Day Free Trial started successfully
    
    # Step 6: Verify landing on Home screen
    Verify Home Screen
    Take Screenshot With Timestamp
    Log    Successfully landed on Home screen
    
    # Step 7: Use Audio Upload to create a note
    Navigate To Audio Upload
    ${transcription}=    Create Audio Note End To End    record    10
    Log    Audio note created with transcription: ${transcription}
    
    # Step 8: Open Note Details screen for the created note
    Return To Home
    Open First Note
    Verify Note Details Screen
    ${note_content}=    Get Note Content
    Log    Opened note details for note with content: ${note_content}
    
    # Step 9: Use Note Tools to translate the note
    Translate Note    ${TRANSLATION_LANGUAGE}
    ${translation_result}=    Verify Translation Result
    Save Translation
    Log    Note translated to ${TRANSLATION_LANGUAGE}: ${translation_result}
    
    # Step 10: Open Note Details screen for the translated note
    Return To Previous Screen
    Verify Note Details Screen
    Log    Opened note details for translated note
    
    # Step 11: Use Note Tools to generate a quiz
    Generate Quiz    Multiple Choice    5
    ${quiz_result}=    Verify Quiz Generation Result
    Save Quiz
    Log    Quiz generated successfully: ${quiz_result}
    
    [Teardown]    Take Screenshot With Timestamp

*** Keywords ***
Test Suite Setup
    [Documentation]    Setup for the entire test suite
    Log    Starting NoteAI End-to-End Test Suite
    Set Global Variable    ${PLATFORM}    android

Test Suite Teardown
    [Documentation]    Cleanup for the entire test suite
    Log    NoteAI End-to-End Test Suite Completed
