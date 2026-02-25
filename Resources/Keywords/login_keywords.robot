*** Settings ***
Library     SeleniumLibrary
Resource        ../Pages/login_page.robot

*** Keywords ***
Login To Application
    [Arguments]     ${Username}     ${Password}
    Wait Until Page Contains Element    ${Username_field}
    Enter Username    ${Username}
    Enter Password    ${Password}
    Click Login Button


Verify Login Result
    [Arguments]     ${Expected}
    Wait Until Page Contains    ${Expected}
