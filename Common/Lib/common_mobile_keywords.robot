*** Settings ***
Library    AppiumLibrary

*** Keywords ***
Wait Element Mobile And Click
    [Arguments]    ${locator}   ${timeout}=10s
    AppiumLibrary.wait until element is visible    ${locator}    ${timeout}
    AppiumLibrary.click element    ${locator}

Wait Element Mobile And Input Text
    [Arguments]    ${locator}   ${text}
    AppiumLibrary.wait until element is visible    ${locator}    timeout=10s
    AppiumLibrary.click element    ${locator}
    AppiumLibrary.input text     ${locator}   ${text}

Wait for element mobile to appear on page
    [Arguments]    ${locator}    ${timeout}=30
    [Documentation]    Try to wait for element at ${locator} with the total timeout of ${timeout}
    wait until keyword succeeds    ${timeout}s    1s    AppiumLibrary.element should be visible    ${locator}

Click element mobile and wait
    [Arguments]    ${locator}    ${expectedItem}    ${timeout}=30
    [Documentation]    Try to click element at ${locator} and wait for ${expectedItem} appears
    ...    with the total timeout of ${timeout}
    Wait Element Mobile And Input Text    ${locator}    ${timeout}
    AppiumLibrary.click element    ${locator}
    Wait for element mobile to appear on page    ${expectedItem}    ${timeout}

Click Element Mobile At Coordinates
    [Arguments]     ${coordinate_X}     ${coordinate_y}
    AppiumLibrary.Click Element At Coordinates    ${coordinate_X}     ${coordinate_y}

Scroll Down If Element Mobile Not Found
    [Arguments]    ${locator}    ${timeout}=30
    FOR    ${i}    IN RANGE    5
        ${check}  run keyword and return status    AppiumLibrary.element should be visible    ${locator}
        Run Keyword If    '${check}'=='False'    AppiumLibrary.Swipe By Percent   50    30    50    80
        exit for loop if   ${check}
    END