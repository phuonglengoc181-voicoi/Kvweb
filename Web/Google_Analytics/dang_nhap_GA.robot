*** Settings ***
Resource        ../../Common/Lib/common_web_keywords.robot
Resource        ../../Common/Lib/common_kiotviet_keywords.robot
Resource        ../../Resources/Environment_Data/Env_Product/${env}.robot

*** Variables ***
${URL_GA}                           https://analytics.google.com/analytics/web
${textbox_email}                    //input[@type="email"]
${textbox_password}                 //input[@type="password"]
${button_next}                      //span[text()="Next"]
${btn_close_kham_pha_GA}            //a[@aria-label="Đóng"]
${logo_text_analytics_brand}        //span[@class="gmp-product-lockup-brand"]
*** Keywords ***
Nhập 'email'
    [Arguments]     ${email}
    wait element and input text     ${textbox_email}        ${email}
    wait element and click          ${button_next}
    wait until element is visible   ${textbox_password}

Nhập 'password'
    [Arguments]     ${password}
    SeleniumLibrary.input text      ${textbox_password}      ${password}
    wait element and click          ${button_next}

Đăng nhập vào Google Analytics
    [Arguments]     ${email}    ${password}
    Open browser url        ${URL_GA}       ${browser}
    Nhập 'email'            ${email}
    Nhập 'password'         ${password}
    Wait for element to appear on page    ${logo_text_analytics_brand}