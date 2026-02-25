*** Settings ***
Library     SeleniumLibrary
Resource    ../Pages/home_page.robot

*** Keywords ***
Logout If Logged In
    Click Logout