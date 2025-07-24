*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_fnb.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/fnb_onboarding_web.robot
Resource    ../../../Web/Kiot_viet/dang_nhap_fnb.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***

*** Test Cases ***
Kiểm tra luồng Onboard Website và Kiểm tra tất cả sản phẩm đã được đồng bộ sau khi Onboard Website
    [Tags]     Onboarding    Onboarding_fnb_01    fnb    dev    staging    live
    Reset merchant fnb về trạng thái chưa onboard      ${merchant_name}       ${platform}
    Đi đến màn hình admin merchant FnB khi chưa onboard website
    Click button khởi tạo ngay
    Click button tiếp theo ở màn hình 'Bạn đang kinh doanh gì?'
    Click button tùy chỉnh từ mẫu có sẵn
    Click button tiếp theo ở màn hình nhập tên cửa hàng
    Click button Hoàn thành
    Kiểm tra pass qua màn đồng bộ dữ liệu

#    Kiểm tra pass qua màn chúc mừng khởi tạo website thành công
#    Kiểm tra có popup new feature và đóng popup
#    Kiểm tra hiển thị popup website khởi tạo thành công
#    Kiểm tra hiển thị và bỏ qua hướng dẫn thiết lập chung

    Kiểm tra kích hoạt website thành công
    [Teardown]    close all browsers

Check iframe trên MHQL FnB
    [Tags]     admin_fnb     AD_FNB_00    fnb    dev    staging    live    smoke
    Đăng nhập quản lý FnB trên Kiotviet    ${web_url}     ${merchant_name}     ${account}    ${password}
    Kiểm tra đi tới iframe website bán hàng từ màn hình Dashboard Fnb
    [Teardown]    close all browsers

*** Keywords ***

