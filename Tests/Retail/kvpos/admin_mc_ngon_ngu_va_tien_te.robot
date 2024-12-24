*** Settings ***
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Retail/admin_merchant_ngon_ngu_va_tien_te.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${USD_first}                (//*[contains(text(),'$')])[1]
*** Test Cases ***
Check màn ngôn ngữ và tiền tệ - Check thay đổi ngôn ngữ
    [Tags]    kvpos     Pos_04    retail    dev    staging    live    system
    Chọn ngôn ngữ và tiền tệ
    Mở website      ${website}    ${browser}
    Kiểm tra website chỉ hiển thị 1 ngôn ngữ
    Chọn ngôn ngữ và tiền tệ    en
    reload page
    Kiểm tra website hiển thị button chọn ngôn ngữ
    Chọn ngôn ngữ và tiền tệ    tien_te=USD
    reload page
    Kiểm tra website hiển thị tiền usd
    [Teardown]      run keywords    close all browsers    AND    Chọn ngôn ngữ và tiền tệ

*** Keywords ***
Kiểm tra website hiển thị tiền usd
    wait until page contains element    ${USD_first}