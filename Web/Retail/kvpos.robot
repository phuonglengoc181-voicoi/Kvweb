*** Settings ***
Resource    ../../Common/Lib/import.robot
*** Keywords ***
Kiểm tra hiển thị màn hình chợ giao diện
    page should contain element    ${title_cho_giao_dien}
*** Variables ***
${title_cho_giao_dien}                  //p[text()="Chợ giao diện"]