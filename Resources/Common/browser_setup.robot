*** Settings ***
Library     SeleniumLibrary
Resource    config.robot

*** Variables ***
${Env}      QA

*** Keywords ***
Open Application
    ${URL}=   Set Variable If    '${Env}'=='DEV'    ${dev_url}
    ...     '${Env}'    ==  'QA'       ${qa_url}
    ...     ${prod_url}
    Open Browser        ${URL}      ${browser}
    Maximize Browser Window
    Wait Until Page Contains Element    id=username
    Set Screenshot Directory    C:/Users/mohit/PycharmProjects/HybridFramework/Reports/screenshots
    Register Keyword To Run On Failure    Capture Page Screenshot

Close Application
    Close Browser