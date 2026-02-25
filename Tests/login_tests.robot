*** Settings ***
Library     SeleniumLibrary
Resource    ../Resources/Common/browser_setup.robot
Resource    ../Resources/Keywords/home_keywords.robot
Resource    ../Resources/Keywords/login_keywords.robot
Resource    ../Resources/Pages/home_page.robot
Resource    ../Resources/Pages/login_page.robot

Library     DataDriver      C:/Users/mohit/PycharmProjects/HybridFramework/Data/login_data.xlsx
Suite Setup     Open Application
Suite Teardown      Close Application
Test Template       Login Test Template

*** Test Cases ***
Login Test
    No Operation
    
*** Keywords ***
Login Test Template
    [Arguments]     ${Username}     ${Password}     ${Expected}
    Login To Application    ${Username}    ${Password}
    Verify Login Result    ${Expected}
    IF    $Expected=='Logged In Successfully'
        Logout If Logged In
    END
