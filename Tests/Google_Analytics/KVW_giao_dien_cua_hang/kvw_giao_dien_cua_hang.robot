*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Kiot_viet/thiet_lap_website.robot
Resource    ../../../Web/Retail/gio_hang.robot
Resource    ../../../Web/Google_Analytics/realtime_report.robot
Resource    ../../../Web/Google_Analytics/dang_nhap_GA.robot
Resource    ../../../Web/Retail/admin_merchant_giao_dien_cua_hang.robot
Suite Setup       Get BearerToken as suite variable    admin

*** Test Cases ***
mc_theme
    [Tags]    GA    merchant    live     kvw_giao_dien_cua_hang    mc_theme
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_theme
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu kho giao diện
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_theme        ${event_count_1}
    [Teardown]    close all browsers

mc_theme_preview
    [Tags]    GA    merchant    live     kvw_giao_dien_cua_hang    mc_theme_preview
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_theme_preview
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu kho giao diện
    Click button xem thử đầu tiên trong chợ giao diện
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_theme_preview        ${event_count_1}
    [Teardown]    close all browsers

mc_theme_detail
    [Tags]    GA    merchant    live     kvw_giao_dien_cua_hang    mc_theme_detail
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_theme_detail
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu kho giao diện
    Click theme đầu tiên trong chợ giao diện
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_theme_detail        ${event_count_1}
    [Teardown]    close all browsers

mc_theme_detail_preview
    [Tags]    GA    merchant    live     kvw_giao_dien_cua_hang    mc_theme_detail_preview
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_theme_detail_preview
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu kho giao diện
    Click theme chưa áp dụng đầu tiên trong chợ giao diện
    Click button xem thử
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_theme_detail_preview        ${event_count_1}
    [Teardown]    close all browsers

mc_theme_detail_apply
    [Tags]    GA    merchant    live     kvw_giao_dien_cua_hang    mc_theme_detail_apply
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_theme_detail_apply
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu kho giao diện
    Click theme chưa áp dụng đầu tiên trong chợ giao diện
    Click button áp dụng giao diện
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_theme_detail_apply        ${event_count_1}
    [Teardown]    close all browsers

mc_theme_detail_breadcrum
    [Tags]    GA    merchant    live     kvw_giao_dien_cua_hang    mc_theme_detail_breadcrum
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_theme_detail_breadcrum
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu kho giao diện
    Click theme chưa áp dụng đầu tiên trong chợ giao diện
    Click link breadcrum chợ giao diện
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_theme_detail_breadcrum        ${event_count_1}
    [Teardown]    close all browsers

mc_theme_detail_edit
    [Tags]    GA    merchant    live     kvw_giao_dien_cua_hang    mc_theme_detail_edit
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_theme_detail_edit
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu kho giao diện
    Click theme đang áp dụng
    Click button chỉnh sửa giao diện
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_theme_detail_edit        ${event_count_1}
    [Teardown]    close all browsers

mc_theme_detail_edit
    [Tags]    GA    merchant    live     kvw_giao_dien_cua_hang    mc_theme_detail_edit
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_theme_detail_edit
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu kho giao diện
    Click theme đang áp dụng
    Click button chỉnh sửa giao diện
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_theme_detail_edit        ${event_count_1}
    [Teardown]    close all browsers

mc_theme_preview_apply
    [Tags]    GA    merchant    live     kvw_giao_dien_cua_hang    mc_theme_preview_apply
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_theme_preview_apply
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu kho giao diện
    Click button xem thử đầu tiên trong chợ giao diện
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Click button áp dụng giao diện
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_theme_preview_apply        ${event_count_1}
    [Teardown]    close all browsers

mc_theme_preview_device
    [Tags]    GA    merchant    live     kvw_giao_dien_cua_hang    mc_theme_preview_device
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_theme_preview_device
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu kho giao diện
    Click button xem thử đầu tiên trong chợ giao diện
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Click button preview máy tính
    Click button preview điện thoại
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_theme_preview_device        ${event_count_1}
    [Teardown]    close all browsers

mc_mystore
    [Tags]    GA    merchant    live     kvw_giao_dien_cua_hang    mc_mystore
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_mystore
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu chỉnh sửa giao diện
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_mystore        ${event_count_1}
    [Teardown]    close all browsers

mc_mystore_edit
    [Tags]    GA    merchant    live     kvw_giao_dien_cua_hang    mc_mystore_edit
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_mystore_edit
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu chỉnh sửa giao diện
    Click button chỉnh sửa giao diện
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_mystore_edit        ${event_count_1}
    [Teardown]    close all browsers

mc_mystore_discover
    [Tags]    GA    merchant    live     kvw_giao_dien_cua_hang    mc_mystore_discover
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_mystore_discover
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu chỉnh sửa giao diện
    Click button khám phá thêm
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_mystore_discover        ${event_count_1}
    [Teardown]    close all browsers