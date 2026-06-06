# Created by leema at 06-06-2026
*** Settings ***
Documentation       Testing the login page
Library     SeleniumLibrary
Resource    ../PageObjects/HomePage.robot

*** Test Cases ***

TestCase-1
    [Tags]     smoke
    Start automation

TestCase-2
    [Tags]      smoke
    Login to the application

TestCase-3
    Shutdown automation