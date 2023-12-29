*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    .././../Api/import_api.robot
*** Variables ***
*** Keywords ***
Mở web-order
    [Arguments]    ${url}    ${browser}
    Open browser url       ${url}    ${browser}
    wait until page finish loading

Đi đến trang chủ
    go to   ${website}
    wait until page finish loading