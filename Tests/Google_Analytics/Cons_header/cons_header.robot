*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Kiot_viet/thiet_lap_website.robot
Resource    ../../../Web/Retail/gio_hang.robot
Resource    ../../../Web/Google_Analytics/realtime_report.robot
Resource    ../../../Web/Google_Analytics/dang_nhap_GA.robot
Resource    ../../../Web/Retail/admin_merchant_danh_muc_san_pham_noi_bat.robot
Suite Setup       Get BearerToken as suite variable    admin

*** Variables ***
${ten_hh_kv}                Coca chai 390ml
${ten_hh_GA_thuoc_tinh}     Hh GA thuoc tinh
*** Test Cases ***
cons_header_logo
    [Tags]    GA    consumer    live     cons_header    cons_header_logo
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       cons_header_logo
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Click logo text trên header
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     cons_header_logo        ${event_count_1}
    [Teardown]    close all browsers

cons_header_search
    [Tags]    GA    consumer    live     cons_trang_chu    cons_header_search
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       cons_header_search
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả             ${ten_hh_kv}
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     cons_header_search        ${event_count_1}
    [Teardown]    close all browsers

cons_header_cart
    [Tags]    GA    consumer    live     cons_trang_chu    cons_header_cart
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       cons_header_cart
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Click vào menu giỏ hàng
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     cons_header_cart        ${event_count_1}
    [Teardown]    close all browsers

cons_header_cate
    [Tags]    GA    consumer    live     cons_trang_chu    cons_header_cate
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       cons_header_cate
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Hover button danh mục sản phẩm
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     cons_header_cate        ${event_count_1}
    [Teardown]    close all browsers

cons_header_hotline
    [Tags]    GA    consumer    live     cons_trang_chu    cons_header_hotline
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       cons_header_hotline
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Click số điện thoại homepage
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     cons_header_hotline        ${event_count_1}
    [Teardown]    close all browsers

*** Keywords ***
Click logo text trên header
    wait element and click      ${header_logo}

*** Variables ***
${header_logo}      //*[@id="header-pattern"]//div/p/p