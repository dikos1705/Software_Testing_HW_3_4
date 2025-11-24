*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/browserstack.robot

*** Variables ***
${BASE_URL}    https://example.com/login

*** Test Cases ***
Chrome - Login is Successful
    [Tags]    chrome
    Open BrowserStack Session    Chrome    Chrome - Login is Successful
    Go To    ${BASE_URL}
    # здесь логика твоего теста
    # Input Text    id=username    test_user
    # Input Text    id=password    secret
    # Click Button  id=login
    # Page Should Contain    Dashboard
    Close BrowserStack Session

Chrome - Main Page Opens
    [Tags]    chrome
    Open BrowserStack Session    Chrome    Chrome - Main Page Opens
    Go To    https://example.com/
    # Page Should Contain    Some text on main page
    Close BrowserStack Session

Firefox - Login is Successful
    [Tags]    firefox
    Open BrowserStack Session    Firefox    Firefox - Login is Successful
    Go To    ${BASE_URL}
    # ...
    Close BrowserStack Session

Firefox - Main Page Opens
    [Tags]    firefox
    Open BrowserStack Session    Firefox    Firefox - Main Page Opens
    Go To    https://example.com/
    # ...
    Close BrowserStack Session

Safari - Login is Successful
    [Tags]    safari
    Open BrowserStack Session    Safari    Safari - Login is Successful
    Go To    ${BASE_URL}
    # ...
    Close BrowserStack Session

Safari - Main Page Opens
    [Tags]    safari
    Open BrowserStack Session    Safari    Safari - Main Page Opens
    Go To    https://example.com/
    # ...
    Close BrowserStack Session
