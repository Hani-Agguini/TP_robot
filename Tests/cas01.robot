*** Settings ***
Documentation    test end to end gestion d'une entreprise
Resource    ../Resources/Keyword.resource
Resource    ../Pages/LandingPage.resource
Resource    ../Pages/SignupPage.resource
Resource    ../Pages/homePage.resource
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
    Page Should Contain    Inscription réussie
    clic sur clients
    Location Should Contain   clients
    Page Should Contain    Aucun client trouvée
    clic sur ajouter client
    Page Should Contain    Raison sociale
    Sleep    2s
    set raison social    ${nom}
    Sleep    2s
    clic sur ajout client
    Page Should Contain    Client ajouté avec succès !
    Sleep    1s
    clic sur devis
    Location Should Contain    devis
    Page Should Contain    Aucun devis trouvée
    Sleep    1s
    clic sur le bouton devis
    Page Should Contain    Informations de la devis