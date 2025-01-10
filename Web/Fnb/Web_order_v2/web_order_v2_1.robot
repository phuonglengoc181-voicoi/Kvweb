*** Settings ***
Resource    ../../../Common/Lib/import.robot

*** Variables ***
${button_chi_nhanh}             //*[@id="section-header"]//*[contains(text(),'chi nhánh')]
${button_thuc_don}              //a[text()='Thực đơn']
*** Keywords ***
Mở web-order v2
    [Arguments]    ${url}    ${browser}
    Open browser url       ${url}    ${browser}
    wait until page finish loading

Đi đến trang chủ
    go to   ${website}
    wait until page finish loading

Mở web-order trong tab mới
    [Arguments]    ${url}
    Open url in new tab     ${url}
    wait until page finish loading

Click button chi nhánh
    wait element and click    ${button_chi_nhanh}

Click button thực đơn
    wait element and click    ${button_thuc_don}