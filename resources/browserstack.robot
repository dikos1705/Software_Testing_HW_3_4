*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BS_USERNAME}     %{BROWSERSTACK_USERNAME}
${BS_ACCESS_KEY}   %{BROWSERSTACK_ACCESS_KEY}
${BS_PROJECT}      Score System UI Tests
${BS_BUILD}        Score System Build
${BS_NAME}         Default Test Name

${BS_REMOTE_URL}   https://${BS_USERNAME}:${BS_ACCESS_KEY}@hub-cloud.browserstack.com/wd/hub

*** Keywords ***
Open BrowserStack Session
    [Arguments]    ${browser}    ${test_name}
    ${caps}=    Create Dictionary
    ...    browserName=${browser}
    ...    os=Windows
    ...    osVersion=11
    ...    projectName=${BS_PROJECT}
    ...    buildName=${BS_BUILD}
    ...    sessionName=${test_name}
    ...    seleniumVersion=4.0.0
    ${json_caps}=    Evaluate    __import__("json").dumps(${caps})
    Open Browser    about:blank    browser=Remote    remote_url=${BS_REMOTE_URL}    desired_capabilities=${caps}

Close BrowserStack Session
    [Documentation]    Закрывает браузер
    Close Browser
