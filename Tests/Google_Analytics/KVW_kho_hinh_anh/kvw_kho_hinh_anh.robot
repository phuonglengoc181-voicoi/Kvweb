*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Kiot_viet/thiet_lap_website.robot
Resource    ../../../Web/Retail/gio_hang.robot
Resource    ../../../Web/Google_Analytics/realtime_report.robot
Resource    ../../../Web/Google_Analytics/dang_nhap_GA.robot
Resource    ../../../Web/Retail/admin_merchant_kho_hinh_anh.robot
Suite Setup       Get BearerToken as suite variable    admin

*** Test Cases ***
mc_media
    [Tags]    GA    merchant    live     kvw_kho_hinh_anh    mc_media
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_media
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu kho hình ảnh
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_media        ${event_count_1}
    [Teardown]    close all browsers

#mc_media_design
#    [Tags]    GA    merchant    live     kvw_kho_hinh_anh    mc_media_design
##Đăng nhập email và vào Realtime report Google Analytics
#    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
#    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
#    Vào menu Realtime
##Lấy số event count trên Realtime report Google Analytics
#    Get event count by event name       mc_media_design
#    Tạo biến thứ tự cho event count     ${event_count}      1
#    Set testcase pass nếu event count khác 0    ${event_count_1}
##thao tác trên KV
#    Đi đến màn hình admin merchant      ${bearertoken}
#    Click menu kho hình ảnh
#    Click button menu thiết kế hình ảnh
##Lấy số event count trên Realtime report Google Analytics lần 2
#    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
#    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
#    Vào menu Realtime
#    Get event count và kiểm tra số event count thay đổi     mc_media_design        ${event_count_1}
#    [Teardown]    close all browsers

mc_media_design_name
    [Tags]    GA    merchant    live     kvw_kho_hinh_anh    mc_media_design_name
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_media_design_name
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Đi đến màn hình thiết kế hình ảnh
    Click button sửa tên bản thiết kế
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_media_design_name        ${event_count_1}
    [Teardown]    close all browsers

mc_media_design_new
    [Tags]    GA    merchant    live     kvw_kho_hinh_anh    mc_media_design_new
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_media_design_new
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Đi đến màn hình thiết kế hình ảnh
    Click button tạo mẫu mới
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_media_design_new        ${event_count_1}
    [Teardown]    close all browsers

mc_media_design_save
    [Tags]    GA    merchant    live     kvw_kho_hinh_anh    mc_media_design_save
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_media_design_save
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Đi đến màn hình thiết kế hình ảnh
    Click button lưu vào thư viện
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_media_design_save        ${event_count_1}
    [Teardown]    close all browsers

mc_media_design_myimage
    [Tags]    GA    merchant    live     kvw_kho_hinh_anh    mc_media_design_myimage
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_media_design_myimage
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Đi đến màn hình thiết kế hình ảnh
    Vào menu ảnh của tôi trong popup thiết kế hình ảnh
    Click textbox tìm kiếm từ khóa
    Click button thêm hình ảnh
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_media_design_myimage        ${event_count_1}
    [Teardown]    close all browsers

mc_media_design_illus
    [Tags]    GA    merchant    live     kvw_kho_hinh_anh    mc_media_design_illus
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_media_design_illus
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Đi đến màn hình thiết kế hình ảnh
    Vào menu hình minh họa trong popup thiết kế hình ảnh
    Click textbox tìm kiếm từ khóa
    Click tab hình họa trang trí
    Click tab hình nền
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_media_design_illus        ${event_count_1}
    [Teardown]    close all browsers

mc_media_design_pattern
    [Tags]    GA    merchant    live     kvw_kho_hinh_anh    mc_media_design_pattern
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_media_design_pattern
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Đi đến màn hình thiết kế hình ảnh
    Vào menu mẫu thiết kế trong popup thiết kế hình ảnh
    Click textbox tìm kiếm từ khóa
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_media_design_pattern        ${event_count_1}
    [Teardown]    close all browsers

mc_media_addimage
    [Tags]    GA    merchant    live     kvw_kho_hinh_anh    mc_media_addimage
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_media_addimage
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu kho hình ảnh
    Click button thêm hình ảnh
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_media_addimage        ${event_count_1}
    [Teardown]    close all browsers

mc_banner
    [Tags]    GA    merchant    live     kvw_kho_hinh_anh    mc_banner
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_banner
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu thiết kế banner
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_banner        ${event_count_1}
    [Teardown]    close all browsers