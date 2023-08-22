*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Kiot_viet/thiet_lap_website.robot
Resource    ../../../Web/Retail/gio_hang.robot
Resource    ../../../Web/Google_Analytics/realtime_report.robot
Resource    ../../../Web/Google_Analytics/dang_nhap_GA.robot
Suite Setup       Get BearerToken as suite variable    admin

*** Test Cases ***
kvw_setting_product_type _ producttypeId: "Hanghoadichvu"
    [Tags]    GA    merchant    live     kvw_thong_tin_cua_hang    kvw_setting_product_type      producttypeId: "Hanghoadichvu"
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kvw_setting_product_type
    Tạo biến thứ tự cho event count     ${event_count}      1
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu thiết lập hàng hóa
    wait element and click              ${checkbox_hang_hoa_dich_vu}
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     kvw_setting_product_type        ${event_count_1}
    [Teardown]    close all browsers

kvw_setting_product_type _ producttypeId: "Hanghoacombo"
    [Tags]    GA    merchant    live     kvw_thong_tin_cua_hang    kvw_setting_product_type      producttypeId: "Hanghoacombo"
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kvw_setting_product_type
    Tạo biến thứ tự cho event count     ${event_count}      1
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu thiết lập hàng hóa
    wait element and click              ${checkbox_hang_hoa_combo}
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     kvw_setting_product_type        ${event_count_1}
    [Teardown]    close all browsers

kvw_setting_product
    [Tags]    GA    merchant    live     kvw_thong_tin_cua_hang    kvw_setting_product
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kvw_setting_product
    Tạo biến thứ tự cho event count     ${event_count}      1
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu thiết lập hàng hóa
    Tắt thiết lập cho phép đặt hàng khi hết tồn kho
    wait element and click              ${radio_btn_con_hang_trong_kho}
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     kvw_setting_product        ${event_count_1}
    [Teardown]    close all browsers

kvw_setting_quality
    [Tags]    GA    merchant    live     kvw_thong_tin_cua_hang    kvw_setting_quality
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kvw_setting_quality
    Tạo biến thứ tự cho event count     ${event_count}      1
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu thiết lập hàng hóa
    wait element and click              ${radio_btn_cho_phep_dat_hang_khi_het_ton_kho}
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     kvw_setting_quality        ${event_count_1}
    [Teardown]    close all browsers

kvw_setting_sync
    [Tags]    GA    merchant    live     kvw_thong_tin_cua_hang    kvw_setting_sync
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kvw_setting_sync
    Tạo biến thứ tự cho event count     ${event_count}      1
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu thiết lập hàng hóa
    Click đồng bộ và kiểm tra đồng bộ đang xử lý
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     kvw_setting_sync        ${event_count_1}
    [Teardown]    close all browsers

kvw_setting_price_promo
    [Tags]    GA    merchant    live     kvw_thong_tin_cua_hang    kvw_setting_price_promo
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kvw_setting_price_promo
    Tạo biến thứ tự cho event count     ${event_count}      1
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu thiết lập hàng hóa
    wait element and click              ${dropdown_list_chon_bang_gia_km}
    wait element and click              ${bang_gia_thu_2_trong_dropdown_list}
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     kvw_setting_price_promo        ${event_count_1}
    [Teardown]    close all browsers

kvw_setting_product_save
    [Tags]    GA    merchant    live     kvw_thong_tin_cua_hang    kvw_setting_product_save
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       kvw_setting_product_save
    Tạo biến thứ tự cho event count     ${event_count}      1
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu thiết lập hàng hóa
    wait element and click              ${radio_btn_cho_phep_dat_hang_khi_het_ton_kho}
    wait element and click              ${button_luu_thay_doi}
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     kvw_setting_product_save        ${event_count_1}
    [Teardown]    close all browsers