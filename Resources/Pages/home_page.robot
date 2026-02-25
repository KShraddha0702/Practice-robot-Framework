*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${Logout_link}      xpath=//a[normalize-space()='Log out']

*** Keywords ***
Click Logout
    Wait Until Page Contains Element    ${Logout_link}
    Click Element    ${Logout_link}