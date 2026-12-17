*** Settings ***
Documentation    landing Page pom
Library    SeleniumLibrary

*** Variables ***
${inscription}=    xpath=//a[@href="/gestion/newcompte"]


*** Keywords ***
CLick sur inscription 
    Click Element    ${inscription}

