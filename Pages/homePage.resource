*** Settings ***
Documentation    home page 
Library    SeleniumLibrary

*** Variables ***
${btn_client}=    xpath://p[contains(text(),'Clients')]
${btn_ajouterClient}=    xpath=//*[@id="scroll_clients_pagination"]/div[1]/div/button
${raison_social}=    xpath://input[@placeholder="Nom de l'entreprise"]
${btn_ajClient}=    xpath://button[contains(text(),'Ajouter le client')]
${btn_devis}=    xpath://p[contains(text(),'Devis')]
${btn_CLdevis}=    xpath=/html/body/div/div/div[2]/div/section/div[1]/div[1]/div[2]/button[8]




*** Keywords ***
clic sur clients
    Click Element    ${btn_client}

clic sur ajouter client
    Click Element    ${btn_ajouterClient}

set raison social
    [Arguments]    ${text}
    Input Text    ${raison_social}    ${text}

clic sur ajout client
    Click Element    ${btn_ajClient}

clic sur devis
    Click Element    ${btn_devis}

clic sur le bouton devis
    Scroll Element Into View   ${btn_CLdevis}
    Wait Until Element Is Visible    ${btn_CLdevis}
    Wait Until Element Is Enabled   ${btn_CLdevis}    
    Click Element    ${btn_CLdevis}