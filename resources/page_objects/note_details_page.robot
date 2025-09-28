*** Settings ***
Resource    ../common.robot

*** Variables ***
# Note Details Screen Elements
${NOTE_DETAILS_TITLE}          accessibility_id=Note Details
${NOTE_CONTENT}                accessibility_id=Note Content
${NOTE_TITLE_FIELD}            accessibility_id=Note Title
${EDIT_BUTTON}                 accessibility_id=Edit
${SHARE_BUTTON}                accessibility_id=Share
${DELETE_BUTTON}               accessibility_id=Delete

# Note Tools Menu
${NOTE_TOOLS_BUTTON}           accessibility_id=Note Tools
${NOTE_TOOLS_MENU}             accessibility_id=Note Tools Menu
${TRANSLATE_OPTION}            accessibility_id=Translate
${SUMMARIZE_OPTION}            accessibility_id=Summarize
${GENERATE_QUIZ_OPTION}        accessibility_id=Generate Quiz
${EXPORT_OPTION}               accessibility_id=Export

# Translation Elements
${TRANSLATE_SCREEN}            accessibility_id=Translate Note
${LANGUAGE_SELECTOR}           accessibility_id=Select Language
${TRANSLATE_BUTTON}            accessibility_id=Translate
${TRANSLATION_RESULT}          accessibility_id=Translation Result
${SAVE_TRANSLATION_BUTTON}     accessibility_id=Save Translation

# Quiz Generation Elements
${QUIZ_SCREEN}                 accessibility_id=Generate Quiz
${QUIZ_TYPE_SELECTOR}          accessibility_id=Quiz Type
${QUESTION_COUNT_SELECTOR}     accessibility_id=Number of Questions
${GENERATE_QUIZ_BUTTON}        accessibility_id=Generate Quiz
${QUIZ_RESULT}                 accessibility_id=Quiz Result
${SAVE_QUIZ_BUTTON}           accessibility_id=Save Quiz

# Common Elements
${BACK_BUTTON}                 accessibility_id=Back
${SAVE_BUTTON}                 accessibility_id=Save
${CANCEL_BUTTON}               accessibility_id=Cancel

*** Keywords ***
Verify Note Details Screen
    [Documentation]    Verify note details screen is displayed
    Wait Until Element Is Visible    ${NOTE_DETAILS_TITLE}    ${TIMEOUT}
    Element Should Be Visible    ${NOTE_CONTENT}
    Element Should Be Visible    ${NOTE_TOOLS_BUTTON}

Get Note Content
    [Documentation]    Get the content of the current note
    Wait Until Element Is Visible    ${NOTE_CONTENT}    ${TIMEOUT}
    ${content}=    Get Text    ${NOTE_CONTENT}
    [Return]    ${content}

Open Note Tools Menu
    [Documentation]    Open the note tools menu
    Wait And Click Element    ${NOTE_TOOLS_BUTTON}
    Wait Until Element Is Visible    ${NOTE_TOOLS_MENU}    ${TIMEOUT}

Select Translate Option
    [Documentation]    Select translate option from note tools
    Open Note Tools Menu
    Wait And Click Element    ${TRANSLATE_OPTION}

Select Generate Quiz Option
    [Documentation]    Select generate quiz option from note tools
    Open Note Tools Menu
    Wait And Click Element    ${GENERATE_QUIZ_OPTION}

Translate Note
    [Documentation]    Translate note to specified language
    [Arguments]    ${target_language}=Spanish
    Select Translate Option
    Wait Until Element Is Visible    ${TRANSLATE_SCREEN}    ${TIMEOUT}
    Wait And Click Element    ${LANGUAGE_SELECTOR}
    
    # Select target language (this would depend on how languages are presented)
    ${language_option}=    Set Variable    accessibility_id=${target_language}
    Wait And Click Element    ${language_option}
    
    Wait And Click Element    ${TRANSLATE_BUTTON}
    Wait Until Element Is Visible    ${TRANSLATION_RESULT}    30s

Verify Translation Result
    [Documentation]    Verify translation result is displayed
    Wait Until Element Is Visible    ${TRANSLATION_RESULT}    ${TIMEOUT}
    ${translation_text}=    Get Text    ${TRANSLATION_RESULT}
    Should Not Be Empty    ${translation_text}
    [Return]    ${translation_text}

Save Translation
    [Documentation]    Save the translated note
    Wait And Click Element    ${SAVE_TRANSLATION_BUTTON}

Generate Quiz
    [Documentation]    Generate quiz from note content
    [Arguments]    ${quiz_type}=Multiple Choice    ${question_count}=5
    Select Generate Quiz Option
    Wait Until Element Is Visible    ${QUIZ_SCREEN}    ${TIMEOUT}
    
    # Select quiz type
    Wait And Click Element    ${QUIZ_TYPE_SELECTOR}
    ${quiz_type_option}=    Set Variable    accessibility_id=${quiz_type}
    Wait And Click Element    ${quiz_type_option}
    
    # Select question count
    Wait And Click Element    ${QUESTION_COUNT_SELECTOR}
    ${count_option}=    Set Variable    accessibility_id=${question_count}
    Wait And Click Element    ${count_option}
    
    Wait And Click Element    ${GENERATE_QUIZ_BUTTON}
    Wait Until Element Is Visible    ${QUIZ_RESULT}    30s

Verify Quiz Generation Result
    [Documentation]    Verify quiz generation result
    Wait Until Element Is Visible    ${QUIZ_RESULT}    ${TIMEOUT}
    ${quiz_content}=    Get Text    ${QUIZ_RESULT}
    Should Not Be Empty    ${quiz_content}
    Should Contain    ${quiz_content}    Question
    [Return]    ${quiz_content}

Save Quiz
    [Documentation]    Save the generated quiz
    Wait And Click Element    ${SAVE_QUIZ_BUTTON}

Return To Previous Screen
    [Documentation]    Return to previous screen
    Wait And Click Element    ${BACK_BUTTON}
