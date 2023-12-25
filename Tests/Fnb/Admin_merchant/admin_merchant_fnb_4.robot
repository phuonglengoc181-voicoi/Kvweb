*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/fnb_thiet_lap_phi_van_chuyen.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***

*** Test Cases ***
Bán trực tuyến - Thiết lập phí vận chuyển - Check ON phí vận chuyển + để trống số tiền
    [Tags]    admin_fnb     AD_FNB_19    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu thiết lập phí vận chuyển
    Kiểm tra toggle phí vận chuyển đồng giá đang bật
    Click button lưu thay đổi thiết lập phí vận chuyển
    Kiểm tra btn Lưu thay đổi disable và textbox số tiền báo 'Vui lòng nhập phí vận chuyển lớn hơn 0'
    [Teardown]    close all browsers

Bán trực tuyến - Thiết lập phí vận chuyển - Check nhập tiền là số >0 và <13 ký tự
    [Tags]    admin_fnb     AD_FNB_20   AD_FNB_21   AD_FNB_22   AD_FNB_23   AD_FNB_24   FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu thiết lập phí vận chuyển
    Kiểm tra toggle phí vận chuyển đồng giá đang bật
    Check nhập tiền là số >0 và <13 ký tự
    Click button lưu thay đổi thiết lập phí vận chuyển
    Kiểm tra lưu thay đổi thành công
    Kiểm tra số tiền ngăn cách phần nghìn bằng dấu .
    Kiểm tra nhập số tiền <0 và hiển thị thông báo Vui lòng nhập phí vận chuyển lớn hơn 0
    Check không cho nhập số tiền tới kí tự thứ 15
    Check nhập số 0000.XXX sẽ Format về XXX
    [Teardown]    run keywords    Xóa số tiền, tắt toggle phí vận chuyển đồng giá và click Lưu thay đổi
    ...    AND    close all browsers

Bán trực tuyến - Thiết lập phí vận chuyển - Check nhập chữ, kí tự đặc biệt, thẻ html
    [Tags]    admin_fnb     AD_FNB_26    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu thiết lập phí vận chuyển
    Kiểm tra toggle phí vận chuyển đồng giá đang bật
    Check không cho nhập chữ, kí tự đặc biệt, thẻ html
    [Teardown]    run keywords    Xóa số tiền, tắt toggle phí vận chuyển đồng giá và click Lưu thay đổi
    ...    AND    close all browsers

Bán trực tuyến - Thiết lập phí vận chuyển - Check action OFF phí vận chuyển + lưu
    [Tags]    admin_fnb     AD_FNB_27    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu thiết lập phí vận chuyển
    Kiểm tra toggle phí vận chuyển đồng giá đang bật
    Check nhập tiền là số >0 và <13 ký tự
    Click button lưu thay đổi thiết lập phí vận chuyển
    Kiểm tra lưu thay đổi thành công
    Kiểm tra toggle phí vận chuyển đồng giá đang tắt
    Click button lưu thay đổi thiết lập phí vận chuyển
    Kiểm tra lưu thay đổi thành công
    Kiểm tra số tiền disable và giữ nguyên giá trị update gần nhất    ${so_tien}
    [Teardown]    run keywords    Xóa số tiền, tắt toggle phí vận chuyển đồng giá và click Lưu thay đổi
    ...    AND    close all browsers

test
    [Tags]    111
    Đi đến màn hình admin merchant FnB
    Click menu thiết lập phí vận chuyển
    Kiểm tra toggle phí vận chuyển đồng giá đang bật
    Check không cho nhập chữ, kí tự đặc biệt, thẻ html
