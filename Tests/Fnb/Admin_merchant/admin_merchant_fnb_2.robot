*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/fnb_mau_hien_thi_giao_dien.robot
Resource    ../../../Api/Fnb/api_mau_hien_thi_giao_dien.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***

*** Test Cases ***
Mẫu hiển thị giao diện - Kho giao diện - Check hiển thị
    [Tags]    admin_fnb     AD_FNB_07    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu mẫu hiển thị giao diện FnB
    Check hiển thị theme đã áp dụng thì button 'Đang áp dụng' bị disable
    [Teardown]    close all browsers

Mẫu hiển thị giao diện - Kho giao diện - theme đã áp dụng - Check popup xem thử
    [Tags]    admin_fnb     AD_FNB_08    FnB    dev    staging    live
    API áp dụng theme Thực Đơn Cơ Bản KV
    Đi đến màn hình admin merchant FnB
    Click menu mẫu hiển thị giao diện FnB

    [Teardown]    close all browsers
