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
Resource    ../../../Web/Page_builder/logo_thuong_hieu.robot
Suite Setup       Get BearerToken as suite variable    admin

*** Variables ***
${ten_hh_kv}                Coca chai 390ml
${ten_hh_GA_thuoc_tinh}     Hh GA thuoc tinh
*** Test Cases ***
pb_brand
    [Tags]    GA    page_builder    live     pb_logo_thuong_hieu    pb_brand
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_brand
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu logo thương hiệu
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_brand        ${event_count_1}
    [Teardown]    close all browsers

pb_brand_back
    [Tags]    GA    page_builder    live     pb_logo_thuong_hieu    pb_brand_back   checked
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_brand_back
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu logo thương hiệu
    Click button back logo thương hiệu
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_brand_back        ${event_count_1}
    [Teardown]    close all browsers

pb_brand_display
    [Tags]    GA    page_builder    live     pb_logo_thuong_hieu    pb_brand_display        checked
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_brand_display
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu logo thương hiệu
    Click Toggle bật/tắt logo thương hiệu
    Click Toggle bật/tắt logo thương hiệu
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_brand_display        ${event_count_1}
    [Teardown]    close all browsers

pb_brand_back_close
    [Tags]    GA    page_builder    live     pb_logo_thuong_hieu    pb_brand_back_close
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_brand_back_close
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu logo thương hiệu
    Click Toggle bật/tắt logo thương hiệu
    Chờ trang page-builder logo thương hiệu nhận data trả về
    Click button back logo thương hiệu
    Click button đóng trong popup hủy chỉnh sửa
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_brand_back_close        ${event_count_1}
    [Teardown]    close all browsers

Test
    [Tags]    111
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    @{win1}    Get Browser Aliases
    Đi đến màn hình page builder    ${bearertoken}
    Switch Browser    ${win1}
    Get event count by event name       pb_brand_back_cancle

Test
    [Tags]    222
    Đi đến màn hình page builder    ${bearertoken}
    @{win1}    get window handles
    Đi đến màn hình page builder    ${bearertoken}
    Switch Browser    ${win1}[0]

pb_brand_back_cancle
    [Tags]    GA    page_builder    live     pb_logo_thuong_hieu    pb_brand_back_cancle      checked
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_brand_back_cancle
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu logo thương hiệu
    Click Toggle bật/tắt logo thương hiệu
    Chờ trang page-builder logo thương hiệu nhận data trả về
    Click button back logo thương hiệu
    Click button xác nhận hủy trong popup hủy chỉnh sửa
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_brand_back_cancle        ${event_count_1}
#    [Teardown]    close all browsers

pb_brand_image
    [Tags]    GA    page_builder    live     pb_logo_thuong_hieu    pb_brand_image
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_brand_image
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu logo thương hiệu
    Kiểm tra toggle thương hiệu đang tắt và click button bật nội dung
    Click button chọn ảnh 1
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_brand_image        ${event_count_1}
    [Teardown]    close all browsers

pb_brand_save
    [Tags]    GA    page_builder    live     pb_logo_thuong_hieu    pb_brand_save
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_brand_save
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu logo thương hiệu
    Kiểm tra toggle thương hiệu đang tắt và click button bật nội dung
    Click Toggle bật/tắt logo thương hiệu
    Chờ trang page-builder logo thương hiệu nhận data trả về
    Click button lưu nháp
    Click menu logo thương hiệu
    Click Toggle bật/tắt logo thương hiệu
    Chờ trang page-builder logo thương hiệu nhận data trả về
    Click button lưu nháp
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_brand_save        ${event_count_1}
    [Teardown]    close all browsers

pb_brand_turnon
    [Tags]    GA    page_builder    live     pb_logo_thuong_hieu    pb_brand_turnon
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       pb_brand_turnon
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình page builder    ${bearertoken}
    Click menu logo thương hiệu
    Kiểm tra toggle thương hiệu đang tắt và click button bật nội dung
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     pb_brand_turnon        ${event_count_1}
    [Teardown]    close all browsers

