*** Settings ***
Documentation    fichier resources 
Library    SeleniumLibrary


*** Keywords ***
init browser 
    Open Browser    https://thrundrz.fr/gestion/    firefox
    Set Selenium Implicit Wait    10s
    Set Browser Implicit Wait    10s