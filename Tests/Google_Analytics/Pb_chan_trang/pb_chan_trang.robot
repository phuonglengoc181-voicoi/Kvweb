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
Resource    ../../../Web/Page_builder/chan_trang.robot
Suite Setup       Get BearerToken as suite variable    admin

*** Variables ***
${ten_hh_kv}                Coca chai 390ml
${ten_hh_GA_thuoc_tinh}     Hh GA thuoc tinh
*** Test Cases ***
pb_footer
    [Tags]    GA    GA_page_builder    live     pb_chan_trang    pb_footer
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_footer
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu chân trang
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_footer        ${event_count_1}
    [Teardown]    close all browsers

pb_footer_back
    [Tags]    GA    GA_page_builder    live     pb_chan_trang    pb_footer_back
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_footer_back
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu chân trang
    Click button back chân trang
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_footer_back        ${event_count_1}
    [Teardown]    close all browsers

pb_footer_back_close
    [Tags]    GA    GA_page_builder    live     pb_chan_trang    pb_footer_back_close
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_footer_layout
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu chân trang
    Click button thay đổi bố cục hiển thị
    Chọn 1 bố cục khác với bố cục đang sử dụng
    Click button back chọn bố cục
    Click button back chân trang
    Click button đóng trong popup hủy chỉnh sửa
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_footer_layout        ${event_count_1}
    [Teardown]    close all browsers

pb_footer_back_cancle
    [Tags]    GA    GA_page_builder    live     pb_chan_trang    pb_footer_back_cancle
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_footer_layout
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu chân trang
    Click button thay đổi bố cục hiển thị
    Chọn 1 bố cục khác với bố cục đang sử dụng
    Click button back chọn bố cục
    Click button back chân trang
    Click button xác nhận hủy trong popup hủy chỉnh sửa
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_footer_layout        ${event_count_1}
    [Teardown]    close all browsers

pb_footer_layout
    [Tags]    GA    GA_page_builder    live     pb_chan_trang    pb_footer_layout
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_footer_layout
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu chân trang
    Click button thay đổi bố cục hiển thị
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_footer_layout        ${event_count_1}
    [Teardown]    close all browsers

pb_footer_layout_type1
    [Tags]    GA    GA_page_builder    live     pb_chan_trang    pb_footer_layout_type1
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_footer_layout_type1
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu chân trang
    Chọn bố cục hiển thị là chân trang kiểu 1
    Click button back chọn bố cục
    Click button chọn ảnh
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_footer_layout_type1        ${event_count_1}
    [Teardown]    close all browsers

pb_footer_layout_type2
    [Tags]    GA    GA_page_builder    live     pb_chan_trang    pb_footer_layout_type2
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_footer_layout_type2
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu chân trang
    Chọn bố cục hiển thị là chân trang kiểu 2
    Click button back chọn bố cục
    Click button chọn ảnh
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_footer_layout_type2        ${event_count_1}
    [Teardown]    close all browsers

pb_footer_save
    [Tags]    GA    GA_page_builder    live     pb_chan_trang    pb_footer_save
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_footer_save
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu chân trang
    Click button thay đổi bố cục hiển thị
    Chọn 1 bố cục khác với bố cục đang sử dụng
    Click button back chọn bố cục
    Click button lưu nháp
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_footer_save        ${event_count_1}
    [Teardown]    close all browsers

pb_footer_copyright
    [Tags]    GA    GA_page_builder    live     pb_chan_trang    pb_footer_copyright
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_footer_copyright
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu chân trang
    Click input textbox bản quyền
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_footer_copyright        ${event_count_1}
    [Teardown]    close all browsers