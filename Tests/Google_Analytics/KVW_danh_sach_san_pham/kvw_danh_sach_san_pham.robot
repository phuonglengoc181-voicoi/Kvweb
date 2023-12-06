*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Kiot_viet/thiet_lap_website.robot
Resource    ../../../Web/Retail/gio_hang.robot
Resource    ../../../Web/Google_Analytics/realtime_report.robot
Resource    ../../../Web/Google_Analytics/dang_nhap_GA.robot
Resource    ../../../Web/Retail/admin_merchant_danh_sach_san_pham.robot
Suite Setup       Get BearerToken as suite variable    admin

*** Test Cases ***
mc_prodlist
    [Tags]    GA    merchant    live     kvw_danh_sach_hang_hoa    mc_prodlist
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_prodlist
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh sách hàng hóa
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_prodlist        ${event_count_1}
    [Teardown]    close all browsers

mc_prodlist_sort
    [Tags]    GA    merchant    live     kvw_danh_sach_hang_hoa    mc_prodlist_sort
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_prodlist_sort
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh sách hàng hóa
    Click icon sort tên sản phẩm
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_prodlist_sort         ${event_count_1}
    [Teardown]    close all browsers

mc_prodlist_search
    [Tags]    GA    merchant    live     kvw_danh_sach_hang_hoa    mc_prodlist_search
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_prodlist_search
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh sách hàng hóa
    Click textbox search tên sản phẩm
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_prodlist_search         ${event_count_1}
    [Teardown]    close all browsers

mc_prodlist_filter
    [Tags]    GA    merchant    live     kvw_danh_sach_hang_hoa    mc_prodlist_filter
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_prodlist_filter
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh sách hàng hóa
    Click button bộ lọc
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_prodlist_filter         ${event_count_1}
    [Teardown]    close all browsers

mc_prodlist_status
    [Tags]    GA    merchant    live     kvw_danh_sach_hang_hoa    mc_prodlist_status
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_prodlist_status
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh sách hàng hóa
    Click button trạng thái của sản phẩm đầu tiên trong bảng danh sách sản phẩm
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_prodlist_status         ${event_count_1}
    [Teardown]    close all browsers

mc_prodlist_sort_cate_del
    [Tags]    GA    merchant    live     kvw_danh_sach_hang_hoa    mc_prodlist_sort_cate_del
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_prodlist_sort_cate_del
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
   Click menu danh sách hàng hóa
    Click button bộ lọc
    Chọn trạng thái Đang hiển thị trên website và click áp dụng bộ lọc
    Tắt bộ lọc đang áp dụng
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_prodlist_sort_cate_del         ${event_count_1}
    [Teardown]    close all browsers

mc_prodlist_filter_close
    [Tags]    GA    merchant    live     kvw_danh_sach_hang_hoa    mc_prodlist_filter_close
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_prodlist_filter_close
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh sách hàng hóa
    Click button bộ lọc
    Click button close tắt popup bộ lọc
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_prodlist_filter_close         ${event_count_1}
    [Teardown]    close all browsers

mc_prodlist_filter_cate
    [Tags]    GA    merchant    live     kvw_danh_sach_hang_hoa    mc_prodlist_filter_cate
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_prodlist_filter_cate
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh sách hàng hóa
    Click button bộ lọc
    Click chọn dropdown-list chọn nhóm hàng
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_prodlist_filter_cate         ${event_count_1}
    [Teardown]    close all browsers

mc_prodlist_filter_status
    [Tags]    GA    merchant    live     kvw_danh_sach_hang_hoa    mc_prodlist_filter_status
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_prodlist_filter_status
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh sách hàng hóa
    Click button bộ lọc
    Click chọn dropdown-list chọn trạng thái
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_prodlist_filter_status         ${event_count_1}
    [Teardown]    close all browsers

mc_prodlist_filter_cancel
    [Tags]    GA    merchant    live     kvw_danh_sach_hang_hoa    mc_prodlist_filter_cancel
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_prodlist_filter_cancel
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh sách hàng hóa
    Click button bộ lọc
    Click button hủy trong popup bộ lọc
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_prodlist_filter_cancel         ${event_count_1}
    [Teardown]    close all browsers

mc_prodlist_filter_apply
    [Tags]    GA    merchant    live     kvw_danh_sach_hang_hoa    mc_prodlist_filter_apply
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_prodlist_filter_apply
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh sách hàng hóa
    Click button bộ lọc
    Click button áp dụng bộ lọc trong popup bộ lọc
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_prodlist_filter_apply         ${event_count_1}
    [Teardown]    close all browsers

mc_prodlist_filter_reset
    [Tags]    GA    merchant    live     kvw_danh_sach_hang_hoa    mc_prodlist_filter_reset
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_prodlist_filter_reset
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh sách hàng hóa
    Click button bộ lọc
    Click button đặt lại trong popup bộ lọc
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_prodlist_filter_reset         ${event_count_1}
    [Teardown]    close all browsers

mc_prodlist_hide
    [Tags]    GA    merchant    live     kvw_danh_sach_hang_hoa    mc_prodlist_hide
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_prodlist_hide
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh sách hàng hóa
    Click checkbox chọn của nhóm hàng đầu tiên
    Click checkbox chọn của nhóm hàng đầu tiên
    Click button thao tác
    Click button ẩn hàng hóa trong dropdown-list thao tác
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_prodlist_hide         ${event_count_1}
    [Teardown]    close all browsers

mc_prodlist_unhide
    [Tags]    GA    merchant    live     kvw_danh_sach_hang_hoa    mc_prodlist_unhide
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_prodlist_unhide
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh sách hàng hóa
    Click checkbox chọn của nhóm hàng đầu tiên
    Click button thao tác
    Click button hiển thị hàng hóa trong dropdown-list thao tác
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_prodlist_unhide         ${event_count_1}
    [Teardown]    close all browsers

mc_prodlist_sellprice
    [Tags]    GA    merchant    live     kvw_danh_sach_hang_hoa    mc_prodlist_sellprice
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_prodlist_sellprice
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh sách hàng hóa
    Click checkbox chọn của nhóm hàng đầu tiên
    Click button thao tác
    Click button hiển thị giá bán trong dropdown-list thao tác
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_prodlist_sellprice        ${event_count_1}
    [Teardown]    close all browsers

mc_prodlist_callprice
    [Tags]    GA    merchant    live     kvw_danh_sach_hang_hoa    mc_prodlist_callprice
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       mc_prodlist_callprice
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Đi đến màn hình admin merchant      ${bearertoken}
    Click menu danh sách hàng hóa
    Click checkbox chọn của nhóm hàng đầu tiên
    Click button thao tác
    Click button hiển thị giá liên hệ trong dropdown-list thao tác
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     mc_prodlist_callprice        ${event_count_1}
    [Teardown]    close all browsers