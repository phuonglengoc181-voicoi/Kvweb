*** Settings ***
Resource    ../../../Common/Lib/import.robot

*** Variables ***
${button_chi_nhanh}             //*[@id="section-header"]//*[contains(text(),'chi nhánh')]
${button_thuc_don}              //a[text()='Thực đơn']
${button_ngon_ngu}              //a[text()='Thực đơn']/preceding-sibling::div//button
${button_tra_cuu_don}           //a[text()='Thực đơn']/preceding-sibling::button
${title_tat_ca_san_pham}        //p[text()='Tất cả']
${title_tra_cuu_don_hang}       //p[text()='Tra cứu đơn hàng']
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

Click button chi nhánh trên theme v2
    wait element and click    ${button_chi_nhanh}

Click button thực đơn trên theme v2
    wait until page contains element    ${button_thuc_don}
    click element using js              ${button_thuc_don}
    wait until page contains element    ${title_tat_ca_san_pham}

Click button ngôn ngữ trên theme v2
    wait until page contains element    ${button_ngon_ngu}
    click element using js              ${button_ngon_ngu}

Click button tra cứu đơn trên theme v2
    wait until page contains element    ${button_tra_cuu_don}
    click element using js              ${button_tra_cuu_don}
    wait until page contains element    ${title_tra_cuu_don_hang}