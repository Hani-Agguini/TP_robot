*** Settings ***
Documentation    test end to end gestion d'une entreprise
Resource    ../Resources/Keyword.resource
Resource    ../Pages/LandingPage.resource
Resource    ../Pages/SignupPage.resource
Library    FakerLibrary

Test Setup    init browser
Test Teardown    Close All Browsers


*** Test Cases ***
test e2e
    CLick sur inscription

    ${nom}=          FakerLibrary.Name
    ${mail}=         FakerLibrary.Email
    ${tel}=    Set Variable   0664175033
    ${numSiret}=     FakerLibrary.Numerify    text=##############
    ${password}=     FakerLibrary.Password

    Remplir formulaire
    ...    ${nom}
    ...    ${mail}
    ...    ${tel}
    ...    ${numSiret}
    ...    ${password}
    
    Wait Until Location Contains    https://thrundrz.fr/gestion/EspaceClient
    Location Should Contain    https://thrundrz.fr/gestion/EspaceClient
