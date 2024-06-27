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
Resource    ../../../Web/Page_builder/banner_phu.robot
Suite Setup       Get BearerToken as suite variable    admin

*** Variables ***
${ten_hh_kv}                Coca chai 390ml
${ten_hh_GA_thuoc_tinh}     Hh GA thuoc tinh
*** Test Cases ***
pb_subbanner
    [Tags]    GA    GA_page_builder    live     pb_banner_phu    pb_subbanner
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_subbanner
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner phụ
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_subbanner        ${event_count_1}
    [Teardown]    close all browsers

pb_subbanner_back
    [Tags]    GA    GA_page_builder    live     pb_banner_phu    pb_subbanner_back
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_subbanner_back
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner phụ
    Click button sub banner back
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_subbanner_back        ${event_count_1}
    [Teardown]    close all browsers

pb_subbanner_display
    [Tags]    GA    GA_page_builder    live     pb_banner_phu    pb_subbanner_display
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_subbanner_display
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner phụ
    Click toggle sub banner display
    Click toggle sub banner display
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_subbanner_display        ${event_count_1}
    [Teardown]    close all browsers

pb_subbanner_back_close
    [Tags]    GA    GA_page_builder    live     pb_banner_phu    pb_subbanner_back_close
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_subbanner_back_close
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner phụ
    Click toggle sub banner display
    Click button sub banner back
    Kiểm tra hiển thị popup hủy chỉnh sửa và click button đóng
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_subbanner_back_close        ${event_count_1}
    [Teardown]    close all browsers

pb_subbanner_back_cancle
    [Tags]    GA    GA_page_builder    live     pb_banner_phu    pb_subbanner_back_cancle
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_subbanner_back_cancle
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner phụ
    Click toggle sub banner display
    Click button sub banner back
    Kiểm tra hiển thị popup hủy chỉnh sửa và click button xác nhận hủy
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_subbanner_back_cancle        ${event_count_1}
    [Teardown]    close all browsers

pb_subbanner_layout
    [Tags]    GA    GA_page_builder    live     pb_banner_phu    pb_subbanner_layout
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_subbanner_layout
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner phụ
    Click button thay đổi bố cục hiển thị
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_subbanner_layout        ${event_count_1}
    [Teardown]    close all browsers

pb_subbanner_layout_type1
    [Tags]    GA    GA_page_builder    live     pb_banner_phu    pb_subbanner_layout_type1
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_subbanner_layout_type1
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner phụ
    Chọn bố cục hiển thị là banner phụ kiểu 1
    Click button back chọn bố cục
    Click button chọn ảnh banner 4/4
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_subbanner_layout_type1        ${event_count_1}
    [Teardown]    close all browsers

pb_subbanner_layout_type2
    [Tags]    GA    GA_page_builder    live     pb_banner_phu    pb_subbanner_layout_type2
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_subbanner_layout_type2
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner phụ
    Chọn bố cục hiển thị là banner phụ kiểu 2
    Click button back chọn bố cục
    Click button chọn ảnh banner 4/4
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_subbanner_layout_type2        ${event_count_1}
    [Teardown]    close all browsers

pb_subbanner_layout_type3
    [Tags]    GA    GA_page_builder    live     pb_banner_phu    pb_subbanner_layout_type3
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_subbanner_layout_type3
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner phụ
    Chọn bố cục hiển thị là banner phụ kiểu 3
    Click button back chọn bố cục
    Click button chọn ảnh banner 4/4
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_subbanner_layout_type3        ${event_count_1}
    [Teardown]    close all browsers

pb_subbanner_save
    [Tags]    GA    GA_page_builder    live     pb_banner_phu    pb_subbanner_save
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_subbanner_save
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner chính
    Click button thay đổi bố cục hiển thị
    Chọn 1 bố cục khác với bố cục đang sử dụng
    Click button back chọn bố cục
    Click button lưu nháp
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_subbanner_save        ${event_count_1}
    [Teardown]    close all browsers

pb_subbanner_turnon
    [Tags]    GA    GA_page_builder    live     pb_banner_phu    pb_subbanner_turnon
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_subbanner_turnon
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu banner phụ
    Kiểm tra toggle dịch vụ đang tắt và click button bật nội dung
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_subbanner_turnon        ${event_count_1}
    [Teardown]    close all browsers