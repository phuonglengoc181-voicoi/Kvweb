*** Settings ***
Library           SeleniumLibrary
Library           String
Library           Collections
Library           OperatingSystem
Library           ./common_web.py

*** Keywords ***
Open browser url
    [Arguments]    ${url}    ${browser}
    [Documentation]    supported browsers: phantomjs, chrome, headlesschrome
    ${browser}    convert to lower case    ${browser}
    Run Keyword If    '${browser}' == 'phantomjs'    Run Keywords    Open phantomjs browser    ${url}
    ...    AND    Maximize browser window
    ...    ELSE IF    '${browser}' == 'chrome'        Start Chrome Browser    ${url}
    ...    ELSE IF    '${browser}' == 'headlesschrome'       Start Chrome Headless Browser    ${url}
    ...    ELSE IF    '${browser}' == 'remote'               Start Chrome Headless Browser Remote    ${url}
    ...    ELSE    fail
    Set selenium implicit wait    1s

Open browser ${url} with ${browser} browser and download to ${dir} directory
    [Documentation]    supported browsers: chrome, headlesschrome
    ${browser}    convert to lower case    ${browser}
    Run Keyword If    '${browser}' == 'chrome'               Start Chrome Browser Dir    ${url}  ${dir}
    ...    ELSE IF    '${browser}' == 'headlesschrome'       Start Chrome Headless Browser Dir    ${url}  ${dir}
    ...    ELSE    should be true    ${FALSE}

Open phantomjs browser
    [Arguments]    ${url}
    ${service_args}=    Create List    --ignore-ssl-errors=true
    Create Webdriver    PhantomJS    service_args=${service_args}
    Go To    ${url}

Start new browser session
    Delete all cookies
    Reload page

Open url in new tab
    [Arguments]    ${url}
    Execute Javascript    window.open('')
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Go to    ${url}

Scroll To Element By Xpath
    [Arguments]    ${locator}
    [Documentation]    Scroll To Element By Xpath
    wait until page contains element    ${locator}
    Execute Javascript    document.evaluate("${locator}", document, null, XPathResult.ANY_TYPE, null).iterateNext().scrollIntoView(false);

Scroll To Element By Xpath with additional alignment
    [Arguments]    ${locator}    ${align_to}=true
    [Documentation]    true - the top of the element will be aligned to the top of the visible area of the scrollable ancestor
    ...    false - the bottom of the element will be aligned to the bottom of the visible area of the scrollable ancestor
    ...    If omitted, it will scroll to the top of the element
    SeleniumLibrary.wait until page contains element    ${locator}
    Execute Javascript    document.evaluate("${locator}", document, null, XPathResult.ANY_TYPE, null).iterateNext().scrollIntoView(${align_to});

Scroll right on page
    Execute Javascript    window.scrollTo(document.body.scrollWidth,document.body.scrollHeight);

Scroll down on page
    Execute Javascript    window.scrollTo(0,document.body.scrollHeight);

Scroll up on page
    execute javascript    window.scrollTo(document.body.scrollHeight,0);

Wait Element And Click
    [Arguments]    ${locator}   ${timeout}=10s
    SeleniumLibrary.Wait Until Element Is Enabled    ${locator}    ${timeout}
    SeleniumLibrary.wait until element is visible    ${locator}    ${timeout}
    SeleniumLibrary.click element    ${locator}

Wait Element And Input Text
    [Arguments]    ${locator}   ${text}
    SeleniumLibrary.wait until element is visible    ${locator}    timeout=10s
    SeleniumLibrary.input text     ${locator}   ${text}

Wait Element And Get Text
    [Arguments]    ${locator}
    SeleniumLibrary.wait until element is visible    ${locator}    timeout=10s
    ${text}     SeleniumLibrary.get text     ${locator}
    [Return]    ${text}

Execute JavaScript Wait Till Element Has Value
    [Arguments]    ${xpath}
    FOR     ${i}    IN RANGE    10
        ${result}    ${value}    run keyword and ignore error    Execute Javascript    return document.evaluate("${xpath}", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.value
        Exit For Loop If    '${value}' != '${EMPTY}'
        Sleep   1s
        should be true    ${i}<10
    END
    [Return]    ${value}

Execute JavaScript Get Text
    [Arguments]    ${xpath}
    FOR     ${i}    IN RANGE    10
        ${none}    ${value}    run keyword and ignore error    Execute Javascript    return document.evaluate("${xpath}", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.text
        Exit For Loop If    '${value}' != '${EMPTY}'
        Sleep   1s
        should be true    ${i}<10
    END
    [Return]    ${value}

Execute JavaScript Click On Element By Xpath
    [Arguments]    ${locator}
    [Documentation]    Execute JavaScript Click On Element By Xpath
    SeleniumLibrary.wait until page contains element    ${locator}
    Execute JavaScript    document.evaluate("${locator}", document, null, XPathResult.ANY_TYPE, null).iterateNext().click()

Click element using JS
    [Arguments]    ${locator}
    [Documentation]    Execute JavaScript Click On Element By Xpath
    Execute JavaScript    document.evaluate("${locator}", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.click()

Clear text using JS
    [Arguments]    ${locator}
    [Documentation]    Execute JavaScript input text On Element By Xpath
    Execute JavaScript    document.evaluate("${locator}", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.value=''

Input text using JS
    [Arguments]    ${locator}       ${value}
    [Documentation]    Execute JavaScript input text On Element By Xpath
    Execute JavaScript    document.evaluate("${locator}", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.value=''
    Execute JavaScript    document.evaluate("${locator}", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.value='${value}'
    Execute JavaScript    document.evaluate("${locator}", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.value='${value}'
    Execute JavaScript    document.evaluate("${locator}", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.value='${value}'
#    Execute JavaScript    document.evaluate("${locator}", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.click()


Click element using JS and wait
    [Arguments]    ${locator}    ${expectedItem}    ${timeout}=30
    [Documentation]    Try to click element at ${locator} and wait for ${expectedItem} appears
    ...    with the total timeout of ${timeout} using JS
    SeleniumLibrary.Wait Until Element Is Visible    ${locator}    ${timeout}
    click element using js   ${locator}
    Wait for element to appear on page    ${expectedItem}    ${timeout}

Input new text
    [Arguments]    ${locator}    ${text}
    [Documentation]    Clear current value of the element then input a new text into it
    clear element text using backspace    ${locator}
    SeleniumLibrary.input text    ${locator}    ${text}

Safely Click Element
    [Arguments]    ${locator}
    [Documentation]    Try to click element at ${locator}
    Wait Until Element Is Visible    ${locator}
    ${passed}=    Run Keyword And Return Status    Click Element    ${locator}
    Run Keyword Unless    ${passed}    Execute JavaScript Click On Element By Xpath    ${locator}

Click element and wait
    [Arguments]    ${locator}    ${expectedItem}    ${timeout}=30
    [Documentation]    Try to click element at ${locator} and wait for ${expectedItem} appears
    ...    with the total timeout of ${timeout}
    SeleniumLibrary.Wait Until Element Is Visible    ${locator}    ${timeout}
    SeleniumLibrary.click element    ${locator}
    Wait for element to appear on page    ${expectedItem}    ${timeout}

Click element and wait for disappearing
    [Arguments]    ${locator}    ${expectedItem}    ${timeout}=30
    [Documentation]    Try to click element at ${locator} and wait for ${expectedItem} not to appear
    ...    with the total timeout of ${timeout}
    Wait Until Element Is Visible    ${locator}    ${timeout}
    click element using js      ${locator}
    Wait for element not to appear on page    ${expectedItem}    ${timeout}

Click element and wait for loading
    [Arguments]    ${locator}
    [Documentation]    Try to click element at ${locator} and wait screen to finish loading data
    click element using js    ${locator}

Click element and wait for loading using js
    [Arguments]    ${locator}
    [Documentation]    Try to click element at ${locator} and wait screen to finish loading data
    click element using js    ${locator}

Click element till it disappear
    [Arguments]    ${xpath}
    FOR     ${i}    IN RANGE    5
        run keyword and ignore error    click element using js    ${xpath}
        ${result}    ${value}    run keyword and ignore error    wait until page does not contain element    ${xpath}
        Exit For Loop If    '${result}' == 'PASS'
        sleep   5s
    END

Try to click on element until expected item appears
    [Arguments]    ${locator}    ${expectedItem}    ${timeout}=30
    [Documentation]    Try to click element at ${locator} and wait for ${expectedItem} appears
    ...    with the total timeout of ${timeout}
    Wait Until Element Is Visible    ${locator}    ${timeout}
    Wait until keyword succeeds    30s    1s    run keywords    click element    ${locator}
    ...    AND    element should be visible    ${expectedItem}

Try to click on element until expected item unappears
    [Arguments]    ${locator}    ${expectedItem}    ${timeout}=30
    [Documentation]    Try to click element at ${locator} and wait for ${expectedItem} appears
    ...    with the total timeout of ${timeout}
    Wait Until Element Is Visible    ${locator}    ${timeout}
    Wait until keyword succeeds    30s    1s    run keywords    click element    ${locator}
    ...    AND    element should not be visible    ${expectedItem}

Click element and wait using JS
    [Arguments]    ${locator}    ${expectedItem}    ${timeout}=30
    [Documentation]    Try to click element at ${locator} and wait for ${expectedItem} appears
    ...    with the total timeout of ${timeout}
    Wait Until Element Is Visible    ${locator}    ${timeout}
    click element using js    ${locator}
    Wait for element to appear on page    ${expectedItem}    ${timeout}

Click element and wait for disappearing using JS
    [Arguments]    ${locator}    ${expectedItem}    ${timeout}=30
    [Documentation]    Try to click element at ${locator} and wait for ${expectedItem} not to appear
    ...    with the total timeout of ${timeout}
    Wait Until Element Is Visible    ${locator}    ${timeout}
    click element using js    ${locator}
    Wait for element not to appear on page    ${expectedItem}    ${timeout}

Verify maxlength is correct
    [Arguments]    ${locator}    ${expectedMaxlength}
    [Documentation]    verify element at ${locator} having correct maxlength on client-side as ${expectedMaxlength}
    Wait Until Element Is Visible    ${locator}
    element should be enabled    ${locator}
    clear element text using backspace    ${locator}
    ${tempLength}    evaluate    ${expectedMaxlength}+1
    ${string}    generate random string    ${tempLength}    123456789
    input text    ${locator}    ${string}
    ${screenText} =    get value    ${locator}
    ${screenTextLength} =    get length    ${screenText}
    should be equal as integers    ${screenTextLength}    ${expectedMaxlength}

Verify min value is correct
    [Arguments]    ${locator}    ${min}
    [Documentation]    verify number field at ${locator} having correct min value on client-side as ${min}
    Wait Until Element Is Visible    ${locator}
    element should be enabled    ${locator}
    clear element text using backspace    ${locator}
    ${testValue}    evaluate    -1
    input text    ${locator}    ${testValue}
    Press Keys       ${locator}    TAB
    ${screenText} =    get value    ${locator}
    should be equal as integers    ${screenText}    ${min}

Wait for element to appear on page
    [Arguments]    ${locator}    ${timeout}=30
    [Documentation]    Try to wait for element at ${locator} with the total timeout of ${timeout}
    wait until keyword succeeds    ${timeout}s    1s    SeleniumLibrary.element should be visible    ${locator}

Wait for element not to appear on page
    [Arguments]    ${locator}    ${timeout}=30
    [Documentation]    Try to wait for element at ${locator} with the total timeout of ${timeout}
    wait until keyword succeeds    ${timeout}s    1s    SeleniumLibrary.element should not be visible    ${locator}

Wait for text to appear on page
    [Arguments]    ${text}    ${timeout}=30
    [Documentation]    Try to wait for selected text to appear with the total timeout of ${timeout}
    SeleniumLibrary.wait until page contains        ${text}    ${timeout}

Wait for text not to appear on page
    [Arguments]    ${text}    ${timeout}=30
    [Documentation]     Try to wait for selected text not to appear with the total timeout of ${timeout}
    SeleniumLibrary.wait until page does not contain        ${text}    ${timeout}

Wait for location to apper on page
    [Arguments]    ${URL}    ${timeout}=30
    wait until location contains           ${URL}      ${timeout}

Input text into textbox
    [Arguments]    ${textbox_loc}    ${text}
    [Documentation]    Input text then save the text to use later
    wait until keyword succeeds    10s    1s    Element Should Be Visible    ${textbox_loc}
    SeleniumLibrary.input text    ${textbox_loc}    ${text}
    [Return]    ${text}

Get all data of similar html elements
    [Arguments]    ${locator}
    [Documentation]    Get all the data of similar DOM objects at ${locator} as a list of strings.
    ${data_list}    Create list
    @{similar_elements}    Get WebElements    ${locator}
    FOR    ${element}    IN    @{similar_elements}
        ${element_text}    get text    ${element}
        append to list    ${data_list}    ${element_text}
    END
    [Return]    ${data_list}


Element value should not empty
    [Arguments]    ${locator}
    ${value}        get actual text      ${locator}
    should not be empty         ${value}

Element value should empty
    [Arguments]    ${locator}
    ${value}        get actual text      ${locator}
    should be empty         ${value}

Append text to item
    [Arguments]    ${locator}    ${append_text}
    [Documentation]    Append text to the selected items
    ${original_text}    Get Text    ${locator}
    Input Text    ${locator}    ${original_text}${append_text}

Get actual text
    [Arguments]    ${locator}
    [Documentation]    Get actual text from any types of item
    ${item_value}    Get Element Attribute    ${locator}    value
    ${item_text}    Get text    ${locator}
    ${actual_text}    run keyword if    '${item_value}'=='${NONE}'    set variable    ${item_text}
    ...    ELSE    set variable    ${item_value}
    [Return]    ${actual_text}

Get actual number
    [Arguments]    ${locator}
    [Documentation]    Get actual text number from any types of item
    ${item_value}    Get Element Attribute    ${locator}    value
    ${item_text}    Get text    ${locator}
    ${actual_text}    run keyword if    '${item_value}'=='${NONE}'    set variable    ${item_text}
    ...    ELSE    set variable    ${item_value}
    ${actual_text}       remove string       ${actual_text}       ,
    [Return]    ${actual_text}

Get inner text
    [Arguments]    ${locator}
    [Documentation]    Get inner html text from item
    ${inner_text}    Execute JavaScript    return document.evaluate("${locator}", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.innerHTML
    [Return]    ${inner_text}

Actual text should be
    [Arguments]    ${locator}    ${expected_value}
    [Documentation]    Get actual text from any types of item should be expected value
    ${actual_text}     get actual text        ${locator}
    should be equal as strings    ${actual_text}    ${expected_value}

Actual text should not be
    [Arguments]    ${locator}    ${expected_value}
    [Documentation]    Get actual text from any types of item should not be expected value
    ${actual_text}    get actual text      ${locator}
    should not be equal as strings    ${actual_text}    ${expected_value}

Actual number should be
    [Arguments]    ${locator}    ${expected_value}
    [Documentation]    Get actual number from any types of item should be expected value
    ${actual_num}     get actual number   ${locator}
    should be equal as numbers    ${actual_num}    ${expected_value}

Actual number should not be
    [Arguments]    ${locator}    ${expected_value}
    [Documentation]    Get actual number from any types of item should not be expected value
    ${actual_num}     get actual number   ${locator}
    should not be equal as numbers    ${actual_num}    ${expected_value}

Clear element text using backspace
    [Arguments]    ${locator}
    [Documentation]    Clear element text using backspace
    ${current_txt}     Get Element Attribute    ${locator}    value
    ${length}   get length     ${current_txt}
    ${length}=    run keyword if    ${length}==0    set variable    10
    ...   ELSE    set variable    ${length}
    FOR    ${int}    IN RANGE    0    ${length}
#        execute javascript    document.evaluate("${locator}", document, null, XPathResult.FIRST_ORDERED_NOD E_TYPE, null).singleNodeValue.select()
        press keys    ${locator}    BACKSPACE
        press keys    ${locator}    BACKSPACE
        ${value}    Get Element Attribute    ${locator}    value
        Exit For Loop If    '${value}' == ''
    END

Set element text to blank
    [Arguments]    ${locator}
    [Documentation]    Set element text to blank
    execute javascript    document.evaluate("${locator}", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.value=''

Default value should be blank
    [Arguments]    ${locator}
    [Documentation]    Verify default value should be blank
    actual text should be      ${locator}       ${EMPTY}

Element value should be trimmed
    [Arguments]    ${locator}
    [Documentation]    Verify selected element at ${locator} should have its value trimmed
    ${raw_string}    set variable    123
    input text    ${locator}    ${SPACE}${raw_string}${SPACE}
    Simulate Event    ${locator}    blur
    ${actual_text}    Get actual text    ${locator}
    should be equal as strings    ${raw_string}    ${actual_text}

Element value should not be trimmed
    [Arguments]    ${locator}
    [Documentation]    Verify selected element at ${locator} should not have its value trimmed
    ${raw_string}    set variable    123
    input text    ${locator}    ${SPACE}${raw_string}${SPACE}
    Simulate Event    ${locator}    blur
    ${actual_text}    Get actual text    ${locator}
    should be equal as strings    ${SPACE}${raw_string}${SPACE}    ${actual_text}

Input value into textbox
    [Arguments]    ${locator}  ${value}
    clear element text using backspace    ${locator}
    input text    ${locator}        ${value}

Lose focus from element
    [Documentation]    Simulate the action losing focus from element
    [Arguments]    ${locator}
#   simulate event    ${locator}    blur
#    press keys       ${locator}      \\9
    Press Keys       ${locator}    TAB

Verify URL path
    [Arguments]    ${url_path}
    ${url}=    get location
    Get Lines Matching Pattern    ${url}    ${url_path}

press key to input
     [Documentation]  Press each single key of a string to input into textbox
     [Arguments]    ${locator}      ${string}
     @{chars}       split string to characters      ${string}
     FOR    ${char}   IN     @{chars}
        press keys       ${locator}      ${char}
        sleep       0.5
     END

drag and drop using js
    [Arguments]    ${locator_from}      ${locator_to}
    [Documentation]    Execute JavaScript drag and drop element
    ${js}        OperatingSystem.Get File              ${CURDIR}/drag_and_drop.js
    Execute Javascript    ${js}; return DragNDrop("${locator_from}","${locator_to}");

Append To Csv File by text
    [Arguments]      ${file}   ${data}
    FOR   ${item}    IN    @{data}
        Log   ${item}
        ${string_input}=  Evaluate  ",".join(${item})
        Append to file     ${file}   ${string_input}\n
    END

Get CSS Property Value
    [Documentation]
    ...    Get the CSS property value of an Element.
    ...
    ...    This keyword retrieves the CSS property value of an element. The element
    ...    is retrieved using the locator.
    ...
    ...    Arguments:
    ...    - locator           (string)    any Selenium Library supported locator xpath/css/id etc.
    ...    - property_name     (string)    the name of the css property for which the value is returned.
    ...
    ...    Returns             (string)    returns the string value of the given css attribute or fails.
    ...
    [Arguments]    ${locator}    ${attribute_name}
    ${css}=         Get WebElement    ${locator}
    ${property_value}=    Call Method       ${css}    value_of_css_property    ${attribute_name}
    [Return]     ${property_value}

Get current URL
    ${current_url}   Get Location
    [Return]       ${current_url}

Switch window to new open tab
    @{windows}                          get window handles
    ${i}    get length                  ${windows}
    ${i}    evaluate    ${i} - 1
    switch window                       ${windows}[${i}]