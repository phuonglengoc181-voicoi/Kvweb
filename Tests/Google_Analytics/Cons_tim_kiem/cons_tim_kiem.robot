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
${ten_hh_kv}                    Coca chai 390ml
${ten_hh_GA_thuoc_tinh}         Hh GA thuoc tinh
${button_bo_loc}                //*[text()="Bộ lọc"]
${button_chon_mua_dau_tien}     (//button[text()="Chọn mua"])[1]
*** Test Cases ***
cons_search_filter
    [Tags]    GA    consumer    live     cons_tim_kiem    cons_search_filter
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       cons_search_filter
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả             ${ten_hh_kv}
    Click button bộ lọc sau khi tìm kiếm
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     cons_search_filter        ${event_count_1}
    [Teardown]    close all browsers

search_addcart
    [Tags]    GA    consumer    live     cons_tim_kiem    search_addcart
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       search_addcart
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả             ${ten_hh_kv}
    Click textbox tìm kiếm sản phẩm
    Click button chọn mua sản phẩm tìm kiếm trên dropdown-list kết quả tìm kiếm
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     search_addcart        ${event_count_1}
    [Teardown]    close all browsers

search_detail_product
    [Tags]    GA    consumer    live     cons_tim_kiem    search_detail_product
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       search_detail_product
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả             ${ten_hh_kv}
    Click textbox tìm kiếm sản phẩm
    Click sản phẩm tìm kiếm trên dropdown-list kết quả tìm kiếm          ${ten_hh_kv}
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     search_detail_product        ${event_count_1}
    [Teardown]    close all browsers

*** Keywords ***
Click button bộ lọc sau khi tìm kiếm
    wait element and click    ${button_bo_loc}

Click button chọn mua sản phẩm tìm kiếm trên dropdown-list kết quả tìm kiếm
    wait element and click    ${button_chon_mua_dau_tien}

Click sản phẩm tìm kiếm trên dropdown-list kết quả tìm kiếm
    [Arguments]    ${ten_hh_kv}
    wait element and click    (//*[text()='${ten_hh_kv}'])[1]