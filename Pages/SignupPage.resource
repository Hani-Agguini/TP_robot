*** Settings ***
Documentation    sign up Page pom
Library    SeleniumLibrary

*** Variables ***
${nomComplet}=    xpath=//input[@placeholder="Jean Dupont"]
${email}=    xpath=//input[@placeholder="contact@societe.com"]
${telephone}=    xpath=//input[@placeholder="+33 6 12 34 56 78"]
${siret}=    xpath=//input[@placeholder="12345678901234"]
${motDePass}=    xpath=//input[@placeholder="********"]
${sinscrire}=    xpath=//button[@type="submit"]


*** Keywords ***
Remplir formulaire
    [Arguments]    ${nom}    ${mail}    ${tel}    ${numSiret}    ${password}

    Input Text    ${nomComplet}    ${nom}
    Input Text    ${email}    ${mail}
    Input Text    ${telephone}    ${tel}
    Input Text    ${siret}    ${numSiret}
    Input Text    ${motDePass}    ${password}
    Click Button    ${sinscrire}