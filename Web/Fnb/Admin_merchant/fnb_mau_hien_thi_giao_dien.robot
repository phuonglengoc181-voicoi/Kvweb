*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Api/Fnb/api_thong_tin_cua_hang_fnb.robot

*** Variables ***


*** Keywords ***
Get tên theme FnB đang áp dụng
    ${resp}    Get thông tin cửa hàng FnB
    ${theme_name}    get value from json    ${resp.json()}    $..data.merchant.theme_name
    set test variable    ${theme_name}    ${theme_name}[0]
    [Return]    ${theme_name}

Check hiển thị theme đã áp dụng thì button 'Đang áp dụng' bị disable
    ${theme_name}   Get tên theme FnB đang áp dụng
    page should contain element    //*[text()='${theme_name}']/parent::div/parent::div/parent::div/following-sibling::div/button[text()='Đang áp dụng' and @disabled]





