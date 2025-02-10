*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/fnb_ngon_ngu_va_tien_te.robot
Resource    ../../../Web/Fnb/Web_order/web_order.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***
${USD_first}                (//*[contains(text(),'$')])[1]
*** Test Cases ***
Ngôn ngữ và tiền tệ - check thay đổi và kiểm tra theme hiển thị ngôn ngữ + tiền tệ
    [Tags]    admin_fnb_v2     AD_FNB_03    FnB    dev    staging    live
    Chọn ngôn ngữ và tiền tệ
    Mở web-order    ${website}    ${browser}
    Kiểm tra website chỉ hiển thị 1 ngôn ngữ
    Chọn ngôn ngữ và tiền tệ    en
    reload page
    Kiểm tra website hiển thị button chọn ngôn ngữ
    Chọn ngôn ngữ và tiền tệ    tien_te=USD
    reload page
    Click button thực đơn
    Kiểm tra website hiển thị tiền usd
    [Teardown]      run keywords    close all browsers    AND    Chọn ngôn ngữ và tiền tệ

*** Keywords ***
Kiểm tra website hiển thị tiền usd
    wait until page contains element    ${USD_first}    30s