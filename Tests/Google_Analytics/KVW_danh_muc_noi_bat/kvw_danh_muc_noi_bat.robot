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

*** Test Cases ***
mc_catetop
    [Tags]    GA    merchant    live     kvw_danh_sach_nhom_hang    mc_catetop
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_catetop
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh mục sản phẩm nổi bật
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_catetop        ${event_count_1}
    [Teardown]    close all browsers

mc_catetop_arrange
    [Tags]    GA    merchant    live     kvw_danh_sach_nhom_hang    mc_catetop_arrange
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_catetop_arrange
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh mục sản phẩm nổi bật
    Click button điều chỉnh thứ tự
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_catetop_arrange        ${event_count_1}
    [Teardown]    close all browsers

mc_catetop_create
    [Tags]    GA    merchant    live     kvw_danh_sach_nhom_hang    mc_catetop_create
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_catetop_create
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh mục sản phẩm nổi bật
    Click button tạo danh mục
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_catetop_create        ${event_count_1}
    [Teardown]    close all browsers

mc_catetop_display
    [Tags]    GA    merchant    live     kvw_danh_sach_nhom_hang    mc_catetop_display
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_catetop_display
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh mục sản phẩm nổi bật
    Click toggle tắt/bật danh mục sản phẩm đầu tiên
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_catetop_display        ${event_count_1}
    [Teardown]    close all browsers

mc_catetop_delete
    [Tags]    GA    merchant    live     kvw_danh_sach_nhom_hang    mc_catetop_delete
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_catetop_delete
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh mục sản phẩm nổi bật
    Click thao tác xóa danh mục nổi bật đầu tiên và ấn nút hủy
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_catetop_delete        ${event_count_1}
    [Teardown]    close all browsers

mc_catetop_edit
    [Tags]    GA    merchant    live     kvw_danh_sach_nhom_hang    mc_catetop_edit
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_catetop_edit
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh mục sản phẩm nổi bật
    Click sửa danh mục nổi bật đầu tiên
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_catetop_edit        ${event_count_1}
    [Teardown]    close all browsers

mc_catetop_arrange_addjust
    [Tags]    GA    merchant    live     kvw_danh_sach_nhom_hang    mc_catetop_arrange_addjust
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_catetop_arrange_addjust
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh mục sản phẩm nổi bật
    Click button điều chỉnh thứ tự
    Click button di chuyển xuống dưới của danh mục sản phẩm đầu tiên
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_catetop_arrange_addjust        ${event_count_1}
    [Teardown]    close all browsers

mc_catetop_arrange_addjust_close
    [Tags]    GA    merchant    live     kvw_danh_sach_nhom_hang    mc_catetop_arrange_addjust_close
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_catetop_arrange_addjust_close
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh mục sản phẩm nổi bật
    Click button điều chỉnh thứ tự
    Click button di chuyển xuống dưới của danh mục sản phẩm đầu tiên
    Click button hủy
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_catetop_arrange_addjust_close        ${event_count_1}
    [Teardown]    close all browsers

mc_catetop_create_name
    [Tags]    GA    merchant    live     kvw_danh_sach_nhom_hang    mc_catetop_create_name
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_catetop_create_name
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh mục sản phẩm nổi bật
    Click button tạo danh mục
    Click textbox nhập tên danh mục hiển thị
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_catetop_create_name        ${event_count_1}
    [Teardown]    close all browsers

mc_catetop_create_addproduct
    [Tags]    GA    merchant    live     kvw_danh_sach_nhom_hang    mc_catetop_create_addproduct
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_catetop_create_addproduct
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh mục sản phẩm nổi bật
    Click button tạo danh mục
    Click button thêm sản phẩm
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_catetop_create_addproduct        ${event_count_1}
    [Teardown]    close all browsers

mc_catetop_create_cf
    [Tags]    GA    merchant    live     kvw_danh_sach_nhom_hang    mc_catetop_create_cf
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_catetop_create_cf
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh mục sản phẩm nổi bật
    Click button tạo danh mục
    Click button hủy
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_catetop_create_cf        ${event_count_1}
    [Teardown]    close all browsers

mc_catetop_edit_name
    [Tags]    GA    merchant    live     kvw_danh_sach_nhom_hang    mc_catetop_edit_name
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_catetop_edit_name
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh mục sản phẩm nổi bật
    Click sửa danh mục nổi bật đầu tiên
    Click textbox nhập tên danh mục hiển thị
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_catetop_edit_name        ${event_count_1}
    [Teardown]    close all browsers

mc_catetop_edit_addproduct
    [Tags]    GA    merchant    live     kvw_danh_sach_nhom_hang    mc_catetop_edit_addproduct
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_catetop_edit_addproduct
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh mục sản phẩm nổi bật
    Click sửa danh mục nổi bật đầu tiên
    Click button thêm sản phẩm
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_catetop_edit_addproduct        ${event_count_1}
    [Teardown]    close all browsers

mc_catetop_edit_arange
    [Tags]    GA    merchant    live     kvw_danh_sach_nhom_hang    mc_catetop_edit_arange
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_catetop_edit_arange
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh mục sản phẩm nổi bật
    Click sửa danh mục nổi bật đầu tiên
    Click button xóa sản phẩm đầu tiên trong danh sách
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_catetop_edit_arange        ${event_count_1}
    [Teardown]    close all browsers

mc_catetop_edit_cf
    [Tags]    GA    merchant    live     kvw_danh_sach_nhom_hang    mc_catetop_edit_cf
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_catetop_edit_cf
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh mục sản phẩm nổi bật
    Click sửa danh mục nổi bật đầu tiên
    Click button xác nhận
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_catetop_edit_cf        ${event_count_1}
    [Teardown]    close all browsers