*** Settings ***
Resource        ../../Common/Lib/common_web_keywords.robot
Resource        ../../Common/Lib/common_kiotviet_keywords.robot
Resource        ../../Resources/Environment_Data/Env_Product/${env}.robot

*** Variables ***
${URL_GA}                           https://analytics.google.com/analytics/web
${URL_firebase}                     https://console.firebase.google.com/
${textbox_email}                    //input[@type="email"]
${textbox_password}                 //input[@type="password"]
${button_next}                      //*[text()="Next"]
${btn_next}                         //button[@id="identifierNext"]
${button_not_now}                   //span[text()="Not now"]
${btn_close_kham_pha_GA}            //a[@aria-label="Đóng"]
${logo_text_analytics_brand}        //span[@class="gmp-product-lockup-brand"]
${logo_firebase}                    //*[@alt="Firebase logo"]
*** Keywords ***
Nhập 'email'
    [Arguments]     ${email}
    wait element and input text     ${textbox_email}        ${email}
    wait element and click          ${button_next}
    wait until element is visible   ${textbox_password}     15s

Nhập 'password'
    [Arguments]     ${password}
    SeleniumLibrary.input text      ${textbox_password}      ${password}
    wait element and click          ${button_next}

#Đăng nhập vào Google Analytics
#    [Arguments]     ${email}    ${password}
#    Open browser url        ${URL_GA}       ${browser}
#    Nhập 'email'            ${email}
#    Nhập 'password'         ${password}
#    ${check}    run keyword and return status    page should contain element    ${button_not_now}
#    run keyword if    ${check}    wait element and click    ${button_not_now}
#    Wait for element to appear on page    ${logo_text_analytics_brand}

Đăng nhập vào Google Analytics
    [Documentation]    key này để đăng nhập vào firebase
    [Arguments]     ${email}    ${password}
    Open browser url        ${URL_firebase}       ${browser}
    Nhập 'email'            ${email}
    Nhập 'password'         ${password}
#    ${check}    run keyword and return status    page should contain element    ${button_not_now}
#    run keyword if    ${check}    wait element and click    ${button_not_now}
    Wait for element to appear on page    ${logo_firebase}