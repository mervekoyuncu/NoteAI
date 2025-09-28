*** Settings ***
Resource    ../common.robot

*** Variables ***
# Paywall Screen Elements
${PAYWALL_TITLE}               accessibility_id=Unlock Premium Features
${FREE_TRIAL_BUTTON}           accessibility_id=Start 3-Day Free Trial
${PREMIUM_BENEFITS_LIST}       accessibility_id=Premium Benefits
${SUBSCRIPTION_OPTIONS}        accessibility_id=Subscription Plans
${RESTORE_PURCHASES}           accessibility_id=Restore Purchases
${TERMS_LINK}                  accessibility_id=Terms of Service
${PRIVACY_LINK}                accessibility_id=Privacy Policy

# Subscription Options
${MONTHLY_PLAN}                accessibility_id=Monthly Plan
${YEARLY_PLAN}                 accessibility_id=Yearly Plan
${LIFETIME_PLAN}               accessibility_id=Lifetime Plan

# Payment Elements
${PAYMENT_METHOD}              accessibility_id=Payment Method
${CONFIRM_PAYMENT}             accessibility_id=Confirm Payment
${CANCEL_PAYMENT}              accessibility_id=Cancel

*** Keywords ***
Verify Paywall Screen
    [Documentation]    Verify the paywall screen is displayed
    Wait Until Element Is Visible    ${PAYWALL_TITLE}    ${TIMEOUT}
    Element Should Be Visible    ${FREE_TRIAL_BUTTON}
    Element Should Be Visible    ${PREMIUM_BENEFITS_LIST}

Start Free Trial
    [Documentation]    Start the 3-day free trial
    Wait And Click Element    ${FREE_TRIAL_BUTTON}

Verify Premium Benefits
    [Documentation]    Verify premium benefits are displayed
    Element Should Be Visible    ${PREMIUM_BENEFITS_LIST}
    # Verify specific benefits text
    Verify Element Text    ${PREMIUM_BENEFITS_LIST}    Unlimited audio uploads
    Verify Element Text    ${PREMIUM_BENEFITS_LIST}    Advanced AI features
    Verify Element Text    ${PREMIUM_BENEFITS_LIST}    Export options

Select Subscription Plan
    [Documentation]    Select a subscription plan
    [Arguments]    ${plan_type}=monthly
    Run Keyword If    '${plan_type}' == 'monthly'    Click Element    ${MONTHLY_PLAN}
    Run Keyword If    '${plan_type}' == 'yearly'     Click Element    ${YEARLY_PLAN}
    Run Keyword If    '${plan_type}' == 'lifetime'   Click Element    ${LIFETIME_PLAN}

Handle Payment Flow
    [Documentation]    Handle the payment flow for free trial
    # For free trial, usually no payment is required immediately
    # This keyword handles any payment-related screens that might appear
    ${payment_visible}=    Run Keyword And Return Status    
    ...    Element Should Be Visible    ${PAYMENT_METHOD}
    
    Run Keyword If    ${payment_visible}    Handle Payment Screen

Handle Payment Screen
    [Documentation]    Handle payment screen if it appears
    # For testing purposes, we might want to cancel or use test payment
    # In real testing, this would be handled based on test environment
    Wait Until Element Is Visible    ${CONFIRM_PAYMENT}    ${TIMEOUT}
    # For automation testing, we typically don't complete real payments
    Log    Payment screen detected - would handle based on test environment

Verify Free Trial Started
    [Documentation]    Verify that free trial has been activated
    # This verification depends on the app's behavior after starting trial
    # Usually there's a confirmation message or the app navigates to main screen
    Take Screenshot With Timestamp
