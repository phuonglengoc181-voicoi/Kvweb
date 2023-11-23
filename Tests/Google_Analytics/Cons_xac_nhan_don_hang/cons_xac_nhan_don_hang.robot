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
${ten_hh_kv}                Coca chai 390ml
${ten_hh_GA_thuoc_tinh}     Hh GA thuoc tinh
*** Test Cases ***
cart_cf_info
    [Tags]    GA    merchant    live     cons_xac_nhan_don_hang    cart_cf_info
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       cart_cf_info
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Click textbox tên người nhận
    Click textbox số điện thoại
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     cart_cf_info        ${event_count_1}
    [Teardown]    close all browsers

cart_cf_order
    [Tags]    GA    merchant    live     cons_xac_nhan_don_hang    cart_cf_order
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       cart_cf_order
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Click radio button nhận tại cửa hàng
    Click radio button giao hàng tận nơi
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     cart_cf_order        ${event_count_1}
    [Teardown]    close all browsers

cart_cf_status
    [Tags]    GA    merchant    live     cons_xac_nhan_don_hang    cart_cf_status
#Đăng nhập email và vào Realtime report Google Analytics
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
#Lấy số event count trên Realtime report Google Analytics
    Get event count by event name       cart_cf_status
    Tạo biến thứ tự cho event count     ${event_count}      1
    Set testcase pass nếu event count khác 0    ${event_count_1}
#thao tác trên KV
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Điền thông tin khách hàng, chọn hình thức nhận tại cửa hàng
    Click đặt hàng và kiểm tra đặt hàng thành công
#Lấy số event count trên Realtime report Google Analytics lần 2
    Đăng nhập vào Google Analytics      ${account_GA}       ${password_GA}
    Kiểm tra đang ở màn hình analytics theo Properties & App    ${properties&app_retail_consumer}
    Vào menu Realtime
    Get event count và kiểm tra số event count thay đổi     cart_cf_status        ${event_count_1}
    [Teardown]    close all browsers