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
Resource    ../../../Web/Page_builder/page_builder.robot
Resource    ../../../Web/Page_builder/banner_top.robot
Suite Setup       Get BearerToken as suite variable    admin

*** Variables ***
${ten_hh_kv}                Coca chai 390ml
${ten_hh_GA_thuoc_tinh}     Hh GA thuoc tinh
*** Test Cases ***
pb_topbanner
    [Tags]    GA    GA_page_builder    live     pb_banner_top    pb_topbanner
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_topbanner
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner top
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_topbanner        ${event_count_1}
    [Teardown]    close all browsers

pb_topbanner_back
    [Tags]    GA    GA_page_builder    live     pb_topbanner_back    pb_banner_top
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_topbanner_back
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner top
    Click button top banner back
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_topbanner_back        ${event_count_1}
    [Teardown]    close all browsers

pb_topbanner_display
    [Tags]    GA    GA_page_builder    live     pb_topbanner_display    pb_banner_top
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_topbanner_display
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner top
    Click toggle top banner display
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_topbanner_display        ${event_count_1}
    [Teardown]    close all browsers

pb_topbanner_back_cancle
    [Tags]    GA    GA_page_builder    live     pb_topbanner_back_cancle    pb_banner_top
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_topbanner_back_cancle
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner top
    Click toggle top banner display
    Click button top banner back
    Kiểm tra hiển thị popup hủy chỉnh sửa và click button xác nhận hủy
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_topbanner_back_cancle        ${event_count_1}
    [Teardown]    close all browsers

pb_topbanner_back_close
    [Tags]    GA    GA_page_builder    live     pb_topbanner_back_close    pb_banner_top
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_topbanner_back_close
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner top
    Click toggle top banner display
    Click button top banner back
    Kiểm tra hiển thị popup hủy chỉnh sửa và click button đóng
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_topbanner_back_close        ${event_count_1}
    [Teardown]    close all browsers

pb_topbanner_layout
    [Tags]    GA    GA_page_builder    live     pb_topbanner_layout    pb_banner_top
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_topbanner_layout
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner top
    Click button thay đổi bố cục hiển thị
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_topbanner_layout        ${event_count_1}
    [Teardown]    close all browsers

pb_topbanner_layout_image
    [Tags]    GA    GA_page_builder    live     pb_topbanner_layout_image    pb_banner_top
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_topbanner_layout_image
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner top
    Chọn bố cục hiển thị là banner hình ảnh
    Click button đổi màu nền
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_topbanner_layout_image        ${event_count_1}
    [Teardown]    close all browsers

pb_topbanner_layout_text
    [Tags]    GA    GA_page_builder    live     pb_topbanner_layout_image    pb_banner_top
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_topbanner_layout_image
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner top
    Chọn bố cục hiển thị là banner văn bản
    Click button đổi màu nền
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_topbanner_layout_image        ${event_count_1}
    [Teardown]    close all browsers

pb_topbanner_save
    [Tags]    GA    GA_page_builder    live     pb_topbanner_save    pb_banner_top
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_topbanner_save
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner top
    Click toggle top banner display
    Click button lưu
    Click menu banner top
    Click toggle top banner display
    Click button lưu
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_topbanner_save        ${event_count_1}
    [Teardown]    close all browsers

pb_topbanner_turnon
    [Tags]    GA    GA_page_builder    live     pb_topbanner_turnon    pb_banner_top
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_topbanner_turnon
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner top
    Kiểm tra banner top đang bật thì click togger để tắt banner top
    Click button bật nội dung
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_topbanner_turnon        ${event_count_1}
    [Teardown]    close all browsers