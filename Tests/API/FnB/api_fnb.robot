*** Settings ***
Resource    ../../../Api/Fnb/api_fnb.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***
*** Test Cases ***
Get thông tin bảng giá
    [Tags]      api_fnb_01      api_fnb    api    fnb    dev    staging    live
    API get thông tin bảng giá

Cập nhật bảng giá
    [Tags]      api_fnb_02      api_fnb    api    fnb    dev    staging    live
    API cập nhật bảng giá       Bảng giá chung

Get thông tin gian hàng fnb
    [Tags]      api_fnb_03      api_fnb    api    fnb    dev    staging    live
    API get thông tin gian hàng fnb

#Kích hoạt emenu/weborder gian hàng fnb
#    [Tags]      api_fnb_04     api_fnb_05      api_fnb    api    retail    dev    staging    live
#    API tắt emenu/weborder gian hàng fnb
#    API kích hoạt emenu/weborder gian hàng fnb

Get danh sách theme fnb
    [Tags]      api_fnb_06      api_fnb    api    fnb    dev    staging    live
    API get danh sách theme fnb

Get thông tin merchant và branch mothod
    [Tags]      api_fnb_07      api_fnb    api    fnb    dev    staging    live
    API get danh sách theme fnb

Lấy thông tin bảng giá
    [Tags]      api_fnb_08      api_fnb    api    fnb    dev    staging    live
    API lấy thông tin bảng giá

#Đồng bộ danh mục từ fnb
#    [Tags]      api_fnb_09      api_fnb    api    retail    dev    staging    live