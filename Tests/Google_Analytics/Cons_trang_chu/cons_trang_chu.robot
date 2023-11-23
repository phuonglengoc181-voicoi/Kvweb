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
home_search
    [Tags]    GA    consumer    live     cons_trang_chu    home_search
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       home_search
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả             ${ten_hh_kv}
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     home_search        ${event_count_1}
    [Teardown]    close all browsers

home_call
    [Tags]    GA    consumer    live     cons_trang_chu    home_call
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       home_call
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Click số điện thoại homepage
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     home_call        ${event_count_1}
    [Teardown]    close all browsers

home_fb
    [Tags]    GA    consumer    live     cons_trang_chu    home_fb
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       home_fb
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Click link facebook homepage
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     home_fb        ${event_count_1}
    [Teardown]    close all browsers

home_cart
    [Tags]    GA    consumer    live     cons_trang_chu    home_cart
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       home_cart
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Click vào menu giỏ hàng
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     home_cart        ${event_count_1}
    [Teardown]    close all browsers

home_sheetb_cate
    [Tags]    GA    consumer    live     cons_trang_chu    home_sheetb_cate
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       home_sheetb_cate
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Hover button danh mục sản phẩm
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     home_sheetb_cate        ${event_count_1}
    [Teardown]    close all browsers

add_to_cart
    [Tags]    GA    consumer    live     cons_trang_chu    add_to_cart
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       add_to_cart
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Click button chọn mua đầu tiên trên trang homepage
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     add_to_cart        ${event_count_1}
    [Teardown]    close all browsers

home_product_detail
    [Tags]    GA    consumer    live     cons_trang_chu    home_product_detail
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       home_product_detail
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Click sản phẩm đầu tiên trên trang homepage
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     home_product_detail        ${event_count_1}
    [Teardown]    close all browsers

home_viewmore_cate
    [Tags]    GA    consumer    live     cons_trang_chu    home_viewmore_cate
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       home_viewmore_cate
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Click button xem thêm sản phẩm đầu tiên trên trang homepage
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     home_viewmore_cate        ${event_count_1}
    [Teardown]    close all browsers

home_sheetb_buynow
    [Tags]    GA    consumer    live     cons_trang_chu    home_sheetb_buynow
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       home_sheetb_buynow
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Điều chỉnh thứ tự cho nhóm hàng Nước ngọt lên đầu trang
    Mở website      ${website}    ${browser}
    Click chọn mua sản phẩm ngoài trang chủ     ${ten_hh_GA_thuoc_tinh}
    Click button mua ngay
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     home_sheetb_buynow        ${event_count_1}
    [Teardown]    close all browsers

home_sheetb_add_to_cart
    [Tags]    GA    consumer    live     cons_trang_chu    home_sheetb_add_to_cart
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       home_sheetb_add_to_cart
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Điều chỉnh thứ tự cho nhóm hàng Nước ngọt lên đầu trang
    Mở website      ${website}    ${browser}
    Click chọn mua sản phẩm ngoài trang chủ     ${ten_hh_GA_thuoc_tinh}
    Click button thêm giỏ hàng
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     home_sheetb_add_to_cart        ${event_count_1}
    [Teardown]    close all browsers