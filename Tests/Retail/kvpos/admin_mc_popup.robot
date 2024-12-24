*** Settings ***
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Retail/popup.robot
Suite Setup        run keyword    Get BearerToken as suite variable    admin
*** Variables ***
${popup_tren_theme}             //div[@role="dialog"]
*** Test Cases ***
Check màn Popup - Check tạo popup - hiển thị lên theme
    [Tags]    kvpos     Pos_02    retail    dev    staging    live    system
    Đi đến màn hình admin merchant
    Click menu popup
    Tạo popup mới
    Mở website      ${website}    ${browser}
    Kiểm tra có popup trên theme    ${ten_popup}
    [Teardown]    run keywords    Đi đến màn hình admin merchant
    ...    AND    Click menu popup
    ...    AND    Xóa popup theo tên popup            ${ten_popup}
    ...    AND    close all browsers

*** Keywords ***
Kiểm tra có popup trên theme
    [Arguments]    ${ten_popup}
    page should contain element    ${popup_tren_theme}
    page should contain element    //*[@alt="${ten_popup}"]