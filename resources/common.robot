*** Settings ***
Library    AppiumLibrary
Library    Collections
Library    OperatingSystem
Library    DateTime
Variables  ../config/test_data.py

*** Variables ***
${PLATFORM}                android
${APPIUM_SERVER}           http://localhost:4723
${CAPABILITIES_FILE}       ${CURDIR}/../config/capabilities.yaml
${TIMEOUT}                 30s
${IMPLICIT_WAIT}          10s

*** Keywords ***
Load Test Capabilities
    [Documentation]    Load device capabilities based on platform
    [Arguments]    ${platform}=android
    # For iOS
    Run Keyword If    '${platform}' == 'ios'    Set iOS Capabilities
    # For Android  
    Run Keyword If    '${platform}' == 'android'    Set Android Capabilities

Set iOS Capabilities
    [Documentation]    Set iOS device capabilities for simulator
    &{ios_caps}=    Create Dictionary
    ...    platformName=iOS
    ...    platformVersion=17.2
    ...    deviceName=iPhone 15
    ...    automationName=XCUITest
    ...    bundleId=com.hubx.noteai
    ...    noReset=false
    ...    fullReset=false
    ...    newCommandTimeout=300
    ...    autoAcceptAlerts=true
    ...    autoDismissAlerts=false
    Set Global Variable    ${CAPABILITIES}    ${ios_caps}

Set Android Capabilities
    [Documentation]    Set Android device capabilities for emulator
    &{android_caps}=    Create Dictionary
    ...    platformName=Android
    ...    platformVersion=14.0
    ...    deviceName=emulator-5554
    ...    automationName=UiAutomator2
    ...    appPackage=com.hubx.noteai
    ...    appActivity=.MainActivity
    ...    noReset=false
    ...    fullReset=false
    ...    newCommandTimeout=300
    ...    autoGrantPermissions=true
    Set Global Variable    ${CAPABILITIES}    ${android_caps}

Setup Test Environment
    [Documentation]    Initialize Appium driver and app
    [Arguments]    ${platform}=android
    Load Test Capabilities    ${platform}
    Open Application    ${APPIUM_SERVER}    &{CAPABILITIES}
    Set Appium Timeout    ${TIMEOUT}
    Set Appium Implicit Wait    ${IMPLICIT_WAIT}

Teardown Test Environment
    [Documentation]    Close application and quit driver
    Close Application

Wait And Click Element
    [Documentation]    Wait for element to be visible and click it
    [Arguments]    ${locator}    ${timeout}=${TIMEOUT}
    Wait Until Element Is Visible    ${locator}    ${timeout}
    Click Element    ${locator}

Wait And Input Text
    [Documentation]    Wait for element and input text
    [Arguments]    ${locator}    ${text}    ${timeout}=${TIMEOUT}
    Wait Until Element Is Visible    ${locator}    ${timeout}
    Input Text    ${locator}    ${text}

Verify Element Text
    [Documentation]    Verify element contains expected text
    [Arguments]    ${locator}    ${expected_text}    ${timeout}=${TIMEOUT}
    Wait Until Element Is Visible    ${locator}    ${timeout}
    ${actual_text}=    Get Text    ${locator}
    Should Contain    ${actual_text}    ${expected_text}

Take Screenshot With Timestamp
    [Documentation]    Take screenshot with timestamp in filename
    ${timestamp}=    Get Current Date    result_format=%Y%m%d_%H%M%S
    ${screenshot_name}=    Set Variable    screenshot_${timestamp}.png
    Capture Page Screenshot    ${screenshot_name}
    [Return]    ${screenshot_name}

Scroll To Element
    [Documentation]    Scroll to make element visible
    [Arguments]    ${locator}    ${direction}=down    ${max_scrolls}=5
    FOR    ${i}    IN RANGE    ${max_scrolls}
        ${element_visible}=    Run Keyword And Return Status    Element Should Be Visible    ${locator}
        Exit For Loop If    ${element_visible}
        Run Keyword If    '${direction}' == 'down'    Swipe    500    800    500    400
        Run Keyword If    '${direction}' == 'up'      Swipe    500    400    500    800
    END
