*** Settings *** 
Resource    ../resources/keywords.robot
 
*** Test Cases ***
Test Case 1 - Valid Login 
    Open SauceDemo 
    Login With Valid Credentials 
    Page Should Contain    Products 
    Close Browser Session 

Test Case 2 - Invalid Login 
    Open SauceDemo
    Input Text  id:user-name    invalid_user
    Input Password  id:password     invalid_password 
    Click Button    id:login-button 
    Page Should Contain     Epic sadface: Username and password do not match any user in this service  
    Close Browser Session 

Test Case 3 - Add One Product To Cart 
    Open SauceDemo 
    Login With Valid Credentials 
    Adds One Product To The Cart 
    Opens The Cart 
    Verifies The Product Is Present 
    Close Browser Session 

Test Case 4 - Multiple Products & Checkout 
    Open SauceDemo 
    Login With Valid Credentials 
    Adds Multiple Products 
    Goes To The Cart 
    Proceeds To Checkout 
    Verifies The Checkout Summary 
    Close Browser Session 
