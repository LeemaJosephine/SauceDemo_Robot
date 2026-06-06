# Created by leema at 06-06-2026
*** Settings ***
Documentation   Testing the LoginPage of Demo application
Library     SeleniumLibrary

*** Variables ***
${BASE_URL}     https://www.saucedemo.com/
${USERNAME}     standard_user
${PASSWORD}     secret_sauce

*** Keywords ***

Start automation
    [Documentation]     Start the robot automation
    [Tags]      smoke
    Open Browser    ${BASE_URL}     chrome
    Maximize Browser Window
    Set Browser Implicit Wait    15s
    Capture Page Screenshot     ../ScreenShots/HomePage.png
    
Login to the application
    [Documentation]     Navigating to login page
    [Tags]      smoke
    Input Text    id=user-name     ${USERNAME}
    Input Text    id=password    ${PASSWORD}
    Click Button    id=login-button
    Capture Page Screenshot     ../ScreenShots/LoginPage.png

Shutdown automation
    [Documentation]     Close Browser
    [Tags]      close
    Close All Browsers
