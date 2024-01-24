*** Settings ***
Resource    ../../../Common/Lib/import.robot

*** Variables ***
*** Keywords ***
Mở e-menu
    [Arguments]    ${url}    ${browser}
    Open browser url       ${url}    ${browser}
    wait until page finish loading

Đi đến trang chủ e-menu
    go to   ${e_menu}
    wait until page finish loading

Mở e-menu trong tab mới
    [Arguments]    ${url}
    Open url in new tab     ${url}
    wait until page finish loading