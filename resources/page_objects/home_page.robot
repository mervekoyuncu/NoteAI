*** Settings ***
Resource    ../common.robot

*** Variables ***
# Home Screen Elements
${HOME_TITLE}                  accessibility_id=Home
${ADD_NOTE_BUTTON}             accessibility_id=Add Note
${AUDIO_UPLOAD_BUTTON}         accessibility_id=Audio Upload
${TEXT_NOTE_BUTTON}            accessibility_id=Text Note
${CAMERA_NOTE_BUTTON}          accessibility_id=Camera Note

# Navigation Elements
${NOTES_TAB}                   accessibility_id=Notes
${SEARCH_TAB}                  accessibility_id=Search
${SETTINGS_TAB}                accessibility_id=Settings
${PROFILE_TAB}                 accessibility_id=Profile

# Search Elements
${SEARCH_BAR}                  accessibility_id=Search Notes
${SEARCH_BUTTON}               accessibility_id=Search
${RECENT_NOTES}                accessibility_id=Recent Notes

# Note List Elements
${NOTE_LIST}                   accessibility_id=Notes List
${FIRST_NOTE}                  xpath=//android.widget.ListView//android.widget.TextView[1]
${NOTE_ITEM}                   accessibility_id=Note Item

*** Keywords ***
Verify Home Screen
    [Documentation]    Verify the home screen is displayed correctly
    Wait Until Element Is Visible    ${HOME_TITLE}    ${TIMEOUT}
    Element Should Be Visible    ${ADD_NOTE_BUTTON}
    Element Should Be Visible    ${NOTES_TAB}

Navigate To Audio Upload
    [Documentation]    Navigate to audio upload feature
    Wait And Click Element    ${ADD_NOTE_BUTTON}
    Wait And Click Element    ${AUDIO_UPLOAD_BUTTON}

Navigate To Text Note
    [Documentation]    Navigate to text note creation
    Wait And Click Element    ${ADD_NOTE_BUTTON}
    Wait And Click Element    ${TEXT_NOTE_BUTTON}

Search For Notes
    [Documentation]    Search for notes using search functionality
    [Arguments]    ${search_term}
    Wait And Click Element    ${SEARCH_TAB}
    Wait And Input Text    ${SEARCH_BAR}    ${search_term}
    Wait And Click Element    ${SEARCH_BUTTON}

Open First Note
    [Documentation]    Open the first note in the list
    Wait Until Element Is Visible    ${NOTE_LIST}    ${TIMEOUT}
    Wait And Click Element    ${FIRST_NOTE}

Open Note By Title
    [Documentation]    Open a note by its title
    [Arguments]    ${note_title}
    ${note_locator}=    Set Variable    accessibility_id=${note_title}
    Scroll To Element    ${note_locator}
    Wait And Click Element    ${note_locator}

Verify Notes List
    [Documentation]    Verify that notes list is displayed
    Wait Until Element Is Visible    ${NOTE_LIST}    ${TIMEOUT}
    Element Should Be Visible    ${NOTE_ITEM}

Navigate To Settings
    [Documentation]    Navigate to settings screen
    Wait And Click Element    ${SETTINGS_TAB}

Return To Home
    [Documentation]    Return to home screen from any other screen
    Wait And Click Element    ${NOTES_TAB}
