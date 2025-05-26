*** Settings ***
Library           SeleniumLibrary

*** Keywords ***
Wait until page finish loading
    [Arguments]      ${timeout}=15s
    ${count}  get element count     ${popup_content}
    Run Keyword If    ${count}!=0   reload page
    run keyword and ignore error    SeleniumLibrary.wait until page does not contain element    ${loading_pannel}                    ${timeout}
    run keyword and ignore error    SeleniumLibrary.wait until page does not contain element    ${loading_mask}                      ${timeout}
#    run keyword and ignore error    SeleniumLibrary.Wait Until Page Contains Element            ${loading_pannel_display_none}       ${timeout}
    run keyword and ignore error    SeleniumLibrary.wait until page does not contain element    ${item_loading}                      30s
    run keyword and ignore error    SeleniumLibrary.wait until page does not contain element    ${item_loading_page_builder}        30s

Wait until table finish loading
    run keyword and ignore error    SeleniumLibrary.wait until page contains element            ${loading_mask}
    run keyword and ignore error    SeleniumLibrary.wait until page does not contain element    ${loading_mask}
    run keyword and ignore error    SeleniumLibrary.wait until page does not contain element    ${icon_loading_progress}

Wait until Google Analytics page finish loading
    [Arguments]      ${timeout}=30s
    ${count}  get element count     ${popup_content}
    Run Keyword If    ${count}!=0   reload page
#    run keyword and ignore error    SeleniumLibrary.wait until page does not contain element    ${loader_message}                    ${timeout}
    run keyword and ignore error    SeleniumLibrary.wait until page does not contain element    ${linear_progress}                   ${timeout}

*** Variables ***
${loading_pannel}                   //div[@id='LoadingPanel' and @style='display: block;']
${loading_pannel_display_none}      //div[@id='LoadingPanel' and @style='display: none;']
${loading_mask}                     //div[@class='k-loading-mask']
${popup_content}                    //div[@class='popover-content']
${item_loading}                     (//*[contains(@class,"MuiCircularProgress-svg")])[last()]
${loader_message}                   //div[@class="loader-message"]
${linear_progress}                  //div[@class="mdc-linear-progress__bar mdc-linear-progress__secondary-bar"]
#${progressbar}                      //div[@role="progressbar"]
${icon_loading_progress}            (//*[contains(@class,"MuiCircularProgress-svg")])[1]
${item_loading_page_builder}        //div[@class="bt-spinner"]