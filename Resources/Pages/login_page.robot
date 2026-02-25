*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${Username_field}       id=username
${Password_field}       id=password
${Login_button}     id=submit


*** Keywords ***
Enter Username
    [Arguments]     ${Username}
    Input Text    id=username    ${Username}

Enter Password
    [Arguments]     ${Password}
    Input Text    id=password    ${Password}

Click Login Button
    Click Element    ${Login_button}

