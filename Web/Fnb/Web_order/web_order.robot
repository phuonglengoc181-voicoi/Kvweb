*** Settings ***
Resource    ../../../Common/Lib/import.robot

*** Variables ***
*** Keywords ***
Mở web-order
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