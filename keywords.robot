*** Settings ***
Library     SeleniumLibrary
Resource    ${CURDIR}/variables.robot

*** Keywords ***
Open SauceDemo 
    Open Browser    ${URL}  ${BROWSER}
    Maximize Browser Window 

Login With Valid Credentials 
    Input Text  id:user-name    ${USERNAME}
    Input Password  id:password     ${PASSWORD}
    Click Button    id:login-button 

Close Browser Session
    Close Browser 

Adds One Product To The Cart 
    Click Button    id:add-to-cart-sauce-labs-backpack 
Opens The Cart 
    Click Element   id:shopping_cart_container 
Verifies The Product Is Present 
    Page Should Contain     Sauce Labs Backpack 

Adds Multiple Products 
    Click Button    id:add-to-cart-sauce-labs-backpack 
    Click Button    id:add-to-cart-sauce-labs-bike-light 
Goes To The Cart 
    Click Element   id:shopping_cart_container
Proceeds To Checkout 
    Click Button    id:checkout 
Verifies The Checkout Summary 
    Page Should Contain     Checkout: Your Information 