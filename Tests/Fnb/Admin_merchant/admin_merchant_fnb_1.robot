*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/fnb_thong_tin_cua_hang.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***

*** Test Cases ***
Thông tin cửa hàng - check thay đổi thông tin cửa hàng
    [Tags]    admin_fnb     AD_FNB_01    FnB    dev    staging    live    testsstaging
    Đi đến màn hình admin merchant FnB
    Click menu thông tin cửa hàng FnB
    Thay đổi thông tin liên hệ
    Get thông tin cửa hàng FnB và kiểm tra các thông tin đã được thay dổi đúng      ${ten_cua_hang}    ${ten_chi_nhanh}     ${so_dien_thoai}     ${dia_chi_cua_hang}
    [Teardown]    close all browsers

Thông tin cửa hàng - Section Lưu thay đổi
    [Tags]    admin_fnb     AD_FNB_02    AD_FNB_03    AD_FNB_04    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu thông tin cửa hàng FnB
    Kiểm tra hiển thị text thay đổi lần cuối
    Thay đổi tên cửa hàng và kiểm tra lưu thay đổi thành công
    reload page
    Kiểm tra lưu lại thời gian lần cuối thay đổi thông tin cửa hàng
    [Teardown]    close all browsers

Thông tin cửa hàng - Xem thực đơn điện tử
    [Tags]    admin_fnb     AD_FNB_05    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click xem thực đơn điện tử
    Kiểm tra hiển thị sang màn theme emenu
    [Teardown]    close all browsers

Thông tin cửa hàng - Xem Website bán hàng
    [Tags]    admin_fnb     AD_FNB_06    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click xem website bán hàng
    Kiểm tra hiển thị sang màn website bán hàng
    [Teardown]    close all browsers
