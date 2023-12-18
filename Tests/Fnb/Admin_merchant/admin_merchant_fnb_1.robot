*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/admin.robot
Resource    ../../../Web/Kiot_viet/dang_nhap.robot
Resource    ../../../Web/Kiot_viet/thiet_lap_website.robot
Resource    ../../../Web/Retail/gio_hang.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot

Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***

*** Test Cases ***
Test
    [Tags]    111
    Đi đến màn hình admin merchant FnB
#    [Teardown]    close all browsers