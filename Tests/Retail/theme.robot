*** Settings ***
Resource    ../../Common/Lib/import.robot
Resource    ../../Api/import_api.robot
Resource    ../../Web/Retail/theme.robot
#Suite Setup        Get BearerToken as suite variable    admin

*** Test Cases ***
Check màn home hiển thị đúng UI
    [Tags]    theme     Theme_01    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Kiểm tra giao diện hiển thị đúng UI

Check luồng tìm kiếm
    [Tags]    111
