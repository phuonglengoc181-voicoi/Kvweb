*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/fnb_ban_va_ma_QR.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***

*** Test Cases ***
Bán tại cửa hàng - Bàn và mã QR (eMenu) - check các action ở bàn và mã QR - Xem mã
    [Tags]    admin_fnb     AD_FNB_16   AD_FNB_17   AD_FNB_18    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu bàn và mã QR
    Click button xem mã đầu tiên trong danh sách mã QR
    Kiểm tra hiển thị ra mã QR
    Click button close mã QR
    Click button tải xuống mã đầu tiên trong danh sách mã QR và kiểm tra tải xuống thành công
#    Click button tải tất cả mã QR và kiếm tra tải xuống thành công
    [Teardown]    close all browsers
