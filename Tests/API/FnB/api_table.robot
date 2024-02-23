*** Settings ***
Resource    ../../../Api/Fnb/api_table.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***
${ten_ban}          Bàn 1
*** Test Cases ***
Get danh sách tables của merchant
    [Tags]      api_table_01      api_table    api    fnb    dev    staging    live
    API get danh sách tables của merchant

Get danh sách tables của merchant
    [Tags]      api_table_02      api_table    api    fnb    dev    staging    live
    API lấy QR code của một bàn     ${ten_ban}

Tải xuống tất cả mã QR
    [Tags]      api_table_03      api_table    api    fnb    dev    staging    live
    API tải xuống tất cả mã QR

#Tải xuống tất cả mã QR
#    [Tags]      api_table_04      api_table    api    fnb    dev    staging    live



