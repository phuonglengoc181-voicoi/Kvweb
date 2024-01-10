*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Web_order/web_order.robot
Resource    ../../../Web/Fnb/Web_order/weborder_man_xac_nhan_don_hang.robot
Resource    ../../../Web/Fnb/Web_order/weborder_man_chi_tiet_don_hang.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***
${ten_danh_muc}                             CLASSIC COCKTAILS
${ten_hh_kv}                                MILANO
${ten_hh_thuoc_tinh}                        Coca chai 390ml
*** Test Cases ***
Kết quả đặt hàng - Check hiển thị
    [Tags]    web_order     weborder_31     weborder_32     weborder_33     weborder_34     weborder_35     weborder_36    eborder_37    FnB    dev    staging    live
    Mở web-order    ${website}    ${browser}
    Thêm hàng hóa vào giỏ hàng và click button xác nhận đơn để đi đến màn xác nhận đơn hàng     ${ten_hh_kv}
    Cập nhật thông tin nhận hàng
    Click button Đặt giao hàng và kiểm tra màn hình chuyển sang màn chi tiết đơn hàng
    Get thời gian đặt đơn hàng trên màn chi tiết đơn hàng
    Kiểm tra đơn hàng hiển thị đúng thông tin đặt hàng   ${order_time}    ${ten_hh_kv}
    [Teardown]    close all browsers

#Kết quả đặt hàng - Check đồng bộ giá theo bảng giá chung
#    [Tags]    web_order     weborder_38    FnB    dev    staging    live
#    Mở web-order    ${website}    ${browser}
#    Thêm hàng hóa vào giỏ hàng và click button xác nhận đơn để đi đến màn xác nhận đơn hàng     ${ten_hh_kv}
#    Cập nhật thông tin nhận hàng
#    Click button Đặt giao hàng và kiểm tra màn hình chuyển sang màn chi tiết đơn hàng
#    ${dia_chi}    Get địa chỉ đặt hàng trên màn chi tiết đơn hàng



