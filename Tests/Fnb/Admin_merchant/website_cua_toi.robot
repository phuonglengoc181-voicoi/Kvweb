*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_fnb.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/fnb_website_cua_toi.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***
${text_thong_bao_dang_dong_bo}             //*[text()='Quá trình đồng bộ đang được xử lý. Vui lòng kiểm tra lại sau']
*** Test Cases ***
V1 - Website của tôi - Check button đồng bộ
    [Tags]    admin_fnb     AD_FNB_05    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu website của tôi
    Click button đồng bộ thủ công
    Kiểm tra hiển thị text thông báo quy trình đồng bộ đang được xử lý
    [Teardown]    close all browsers

V1 - Thông tin cửa hàng - Xem thực đơn điện tử
    [Tags]    admin_fnb     AD_FNB_06.1    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu website của tôi
    Click xem thực đơn điện tử
    Kiểm tra hiển thị sang màn theme emenu
    [Teardown]    close all browsers

V1 - Thông tin cửa hàng - Xem Website bán hàng
    [Tags]    admin_fnb     AD_FNB_06    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu website của tôi
    Click xem website bán hàng
    Kiểm tra hiển thị sang màn website bán hàng
    [Teardown]    close all browsers

V1 - Kiểm tra hiển thị banner quảng cáo website ver2.0 và button Trải nghiệm ngay
    [Tags]    admin_fnb     AD_FNB_07.1    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu website của tôi
    Kiểm tra hiển thị banner quảng cáo website ver2.0
    Kiểm tra button trải nghiệm ngay trên banner quảng cáo website ver2.0
    [Teardown]    close all browsers

V1 - Bật/tắt Bán tại cửa hàng - Bán hàng trực tuyến - check điều hướng
    [Tags]    admin_fnb     AD_FNB_07.2    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu website của tôi
    V1 - Kiểm tra tính năng Bán tại cửa hàng đang tắt
    V1 - Kiểm tra tính năng Bán tại cửa hàng đang bật
    Kiểm tra click button 'Bảng giá bán' tại phần Emenu/Bán tại cửa hàng sẽ điều hướng sang menu Cài đặt hiển thị - Thiết lập bảng giá bán
    Click menu website của tôi
    Kiểm tra click button 'Bàn và mã QR' sẽ điều hướng sang menu Cài đặt hiển thị - Thiết lập bảng giá bán
    Click menu website của tôi
    V1 - Kiểm tra tính năng Bán hàng trực tuyến đang tắt
    V1 - Kiểm tra tính năng Bán hàng trực tuyến đang bật
    Kiểm tra click button 'Bảng giá bán' tại phần Weborder/Bán hàng trực tuyến sẽ điều hướng sang menu Cài đặt hiển thị - Thiết lập bảng giá bán
    Click menu website của tôi
    Kiểm tra click button 'Phí vận chuyển' sẽ điều hướng sang menu Cài đặt hiển thị - Thiết lập phí vận chuyển
    Click menu website của tôi
    Kiểm tra click button 'Tên miền' sẽ điều hướng sang menu Tên miền
    [Teardown]    close all browsers

V1 - Kiểm tra button copy link
    [Tags]    admin_fnb     AD_FNB_07.3    FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu website của tôi
    Click button copy link ở giao diện V1 và kiểm tra sao chép thành công
    [Teardown]    close all browsers

V1 - Kiểm tra upgrade website lên V2
    [Tags]    admin_fnb     AD_FNB_07.4    FnB    dev    staging    live
    API upgrade website lên Ver 2.0
    [Teardown]    run keyword and ignore error    API downgrade website về Ver 1.0

*** Keywords ***
Kiểm tra hiển thị text thông báo quy trình đồng bộ đang được xử lý
    wait until page contains element    ${text_thong_bao_dang_dong_bo}

