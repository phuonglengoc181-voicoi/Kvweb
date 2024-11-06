*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_fnb.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/fnb_website_cua_toi.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***

*** Test Cases ***
V2 - Thông tin cửa hàng - Xem thực đơn điện tử
    [Tags]    admin_fnb_v2     AD_FNB_07.5    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu website của tôi
    Click xem thực đơn điện tử
    Kiểm tra hiển thị sang màn theme emenu
    [Teardown]    close all browsers

V2 - Thông tin cửa hàng - Xem Website trực tuyến
    [Tags]    admin_fnb_v2     AD_FNB_07.6    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu website của tôi
    Click xem website trực tuyến
    Kiểm tra hiển thị sang màn website trực tuyến
    [Teardown]    close all browsers

V2 - Kiểm tra hiển thị banner chỉnh sửa giao diện và button chỉnh sửa giao diện
    [Tags]    admin_fnb_v2     AD_FNB_07.7    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu website của tôi
    Kiểm tra hiển thị banner chỉnh sửa giao diện v2
    Kiểm tra button chỉnh sửa giao diện trên banner quảng cáo chỉnh sửa giao diện
    [Teardown]    close all browsers

V2 - Bật/tắt Thực đơn điện tử - Website trực tuyến - check điều hướng
    [Tags]    admin_fnb_v2     AD_FNB_07.8    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu website của tôi
    V2 - Kiểm tra tính năng Thực đơn điện tử đang tắt
    V2 - Kiểm tra tính năng Thực đơn điện tử đang bật
    Kiểm tra click button 'Bảng giá bán' ở trên sẽ điều hướng sang menu Cài đặt hiển thị - Thiết lập bảng giá bán
    Click menu website của tôi
    Kiểm tra click button 'Bàn và mã QR' sẽ điều hướng sang menu Cài đặt hiển thị - Thiết lập bảng giá bán
    Click menu website của tôi
    V2 - Kiểm tra tính năng Website trực tuyến đang tắt
    V2 - Kiểm tra tính năng Website trực tuyến đang bật
    Kiểm tra click button 'Bảng giá bán' ở dưới sẽ điều hướng sang menu Cài đặt hiển thị - Thiết lập bảng giá bán
    Click menu website của tôi
    Kiểm tra click button 'Phí vận chuyển' sẽ điều hướng sang menu Cài đặt hiển thị - Thiết lập phí vận chuyển
    Click menu website của tôi
    Kiểm tra click button 'Tên miền' sẽ điều hướng sang menu Tên miền
    [Teardown]    close all browsers

V2 - Kiểm tra button copy link
    [Tags]    admin_fnb_v2     AD_FNB_07.9    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu website của tôi
    Click button copy link ở giao diện V2 và kiểm tra sao chép thành công
    [Teardown]    close all browsers

