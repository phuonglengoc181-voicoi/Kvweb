*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
*** Keywords ***
Đi đến màn hình admin merchant FnB
    [Arguments]    ${token}=${access_token}
    Open browser url       ${URL_ADMIN_MERCHANT}/fnb/sso?platform=fnb&code=${token}    ${browser}
    wait until page finish loading