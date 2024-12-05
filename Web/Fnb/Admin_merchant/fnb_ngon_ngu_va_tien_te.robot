*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Api/Fnb/api_ngon_ngu_va_tien_te_fnb.robot

*** Variables ***
${textbox_ngon_ngu}                     //input[@placeholder]
${button_ngon_ngu_theme}                //a[text()='Thực đơn']/preceding-sibling::div//button
${button_thuc_don}                      //a[text()='Thực đơn']
*** Keywords ***
Chọn ngôn ngữ và tiền tệ
    [Documentation]    ${ngon_ngu_add_them} nhập en, ko...    ${tien_te} là VND, USD      ${ngon_ngu_mac_dinh} là vi hoặc en
    [Arguments]    ${ngon_ngu_add_them}=null    ${tien_te}=VND    ${ngon_ngu_mac_dinh}=vi
    API update ngôn ngữ và tiền tệ FnB    ${ngon_ngu_add_them}    ${tien_te}    ${ngon_ngu_mac_dinh}

Kiểm tra website chỉ hiển thị 1 ngôn ngữ
    page should not contain element     ${button_ngon_ngu_theme}

Kiểm tra website hiển thị button chọn ngôn ngữ
    wait until page contains element    ${button_ngon_ngu_theme}    30s

Click button thực đơn
    wait element and click              ${button_thuc_don}