*** Settings ***
Resource    ../common.robot

*** Variables ***
# Audio Upload Screen Elements
${AUDIO_UPLOAD_TITLE}          accessibility_id=Audio Upload
${RECORD_BUTTON}               accessibility_id=Record
${STOP_RECORD_BUTTON}          accessibility_id=Stop Recording
${PLAY_BUTTON}                 accessibility_id=Play
${UPLOAD_FILE_BUTTON}          accessibility_id=Upload File
${TRANSCRIBE_BUTTON}           accessibility_id=Transcribe

# Recording Controls
${RECORDING_INDICATOR}         accessibility_id=Recording
${RECORDING_TIME}              accessibility_id=Recording Time
${PAUSE_BUTTON}                accessibility_id=Pause
${RESUME_BUTTON}               accessibility_id=Resume

# File Upload Elements
${FILE_BROWSER}                accessibility_id=File Browser
${SELECT_FILE_BUTTON}          accessibility_id=Select File
${AUDIO_FILE_LIST}             accessibility_id=Audio Files

# Progress Elements
${UPLOAD_PROGRESS}             accessibility_id=Upload Progress
${TRANSCRIPTION_PROGRESS}      accessibility_id=Transcription Progress
${PROCESSING_INDICATOR}        accessibility_id=Processing

# Result Elements
${TRANSCRIPTION_RESULT}        accessibility_id=Transcription Result
${SAVE_NOTE_BUTTON}           accessibility_id=Save Note
${CANCEL_BUTTON}              accessibility_id=Cancel

*** Keywords ***
Verify Audio Upload Screen
    [Documentation]    Verify audio upload screen is displayed
    Wait Until Element Is Visible    ${AUDIO_UPLOAD_TITLE}    ${TIMEOUT}
    Element Should Be Visible    ${RECORD_BUTTON}
    Element Should Be Visible    ${UPLOAD_FILE_BUTTON}

Record Audio Note
    [Documentation]    Record a new audio note
    [Arguments]    ${recording_duration}=5
    Wait And Click Element    ${RECORD_BUTTON}
    Wait Until Element Is Visible    ${RECORDING_INDICATOR}    ${TIMEOUT}
    Sleep    ${recording_duration}s
    Wait And Click Element    ${STOP_RECORD_BUTTON}

Upload Audio File
    [Documentation]    Upload an audio file from device
    [Arguments]    ${file_path}=sample_audio.mp3
    Wait And Click Element    ${UPLOAD_FILE_BUTTON}
    Wait Until Element Is Visible    ${FILE_BROWSER}    ${TIMEOUT}
    # In real testing, this would interact with the file browser
    # For automation, we might need to prepare test files
    Wait And Click Element    ${SELECT_FILE_BUTTON}

Start Transcription
    [Documentation]    Start the transcription process
    Wait And Click Element    ${TRANSCRIBE_BUTTON}
    Wait Until Element Is Visible    ${PROCESSING_INDICATOR}    ${TIMEOUT}

Wait For Transcription Complete
    [Documentation]    Wait for transcription to complete
    Wait Until Element Is Visible    ${TRANSCRIPTION_RESULT}    60s
    Element Should Be Visible    ${SAVE_NOTE_BUTTON}

Verify Transcription Result
    [Documentation]    Verify transcription result is displayed
    Wait Until Element Is Visible    ${TRANSCRIPTION_RESULT}    ${TIMEOUT}
    ${transcription_text}=    Get Text    ${TRANSCRIPTION_RESULT}
    Should Not Be Empty    ${transcription_text}
    [Return]    ${transcription_text}

Save Audio Note
    [Documentation]    Save the transcribed note
    Wait And Click Element    ${SAVE_NOTE_BUTTON}

Cancel Audio Upload
    [Documentation]    Cancel the audio upload process
    Wait And Click Element    ${CANCEL_BUTTON}

Create Audio Note End To End
    [Documentation]    Complete end-to-end audio note creation
    [Arguments]    ${method}=record    ${duration}=5
    Verify Audio Upload Screen
    Run Keyword If    '${method}' == 'record'    Record Audio Note    ${duration}
    Run Keyword If    '${method}' == 'upload'    Upload Audio File
    Start Transcription
    Wait For Transcription Complete
    ${transcription}=    Verify Transcription Result
    Save Audio Note
    [Return]    ${transcription}
