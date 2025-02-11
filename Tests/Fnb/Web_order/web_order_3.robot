*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Web_order/web_order.robot
Resource    ../../../Web/Fnb/Web_order/weborder_man_xac_nhan_don_hang.robot
Resource    ../../../Web/Fnb/Admin_merchant/fnb_thiet_lap_phi_van_chuyen.robot
Suite Setup        run keyword    Get accessToken login by FnB as suite variable    admin

*** Variables ***
${ten_danh_muc}                             CLASSIC COCKTAILS
${ten_hh_kv}                                MILANO
${ten_hh_thuoc_tinh}                        Coca chai 390ml
*** Test Cases ***
Màn xác nhận đơn hàng - Check đơn hàng - Check hiển thị
    [Tags]    web_order     weborder_25    weborder_26     FnB    dev    staging    live
    Mở web-order    ${website}    ${browser}
    Thêm hàng hóa vào giỏ hàng và click button xác nhận đơn để đi đến màn xác nhận đơn hàng     ${ten_hh_kv}
    Kiểm tra hiển thị đúng thông tin sản phẩm được mua      ${ten_hh_kv}    ${quantity}
    Cập nhật thông tin nhận hàng
    Click button Đặt giao hàng và kiểm tra màn hình chuyển sang màn chi tiết đơn hàng
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - Check đơn hàng - Mua hàng khi khi có thay đổi thông tin sản phẩm
    [Tags]    web_order     weborder_27    FnB    dev    staging    live
    Mở web-order    ${website}    ${browser}
    Thêm hàng hóa vào giỏ hàng và click button xác nhận đơn để đi đến màn xác nhận đơn hàng     ${ten_hh_kv}
    Cập nhật thông tin nhận hàng
    Thay đổi giá sản phẩm       ${ten_hh_kv}
    Click button Đặt giao hàng và kiểm tra hiển thị popup thông báo thay đổi và update sản phẩm về đúng thông tin đã thay đổi ở màn giỏ hàng        ${ten_hh_kv}        ${price}
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - check phí giao hàng - Chưa thiết lập phí giao hàng
    [Tags]    web_order     weborder_28     FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu cài đặt hiển thị
    Click menu thiết lập phí vận chuyển
    Kiểm tra toggle phí vận chuyển đồng giá đang tắt
    Mở web-order    ${website}    ${browser}
    Thêm hàng hóa vào giỏ hàng và click button xác nhận đơn để đi đến màn xác nhận đơn hàng     ${ten_hh_kv}
    Cập nhật thông tin nhận hàng
    Kiểm tra hiển thị thông báo cửa hàng gọi điện lại xác nhận chi phí trong màn xác nhận đơn hàng
    Click button Đặt giao hàng và kiểm tra màn hình chuyển sang màn chi tiết đơn hàng
    Kiểm tra hiển thị thông báo cửa hàng gọi điện lại xác nhận chi phí trong màn chi tiết đơn hàng
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - check phí giao hàng - Check thiết lập phí giao hàng mặc định
    [Tags]    web_order     weborder_29     FnB    dev    staging    live
    Đi đến màn hình admin merchant FnB
    Click menu cài đặt hiển thị
    Click menu thiết lập phí vận chuyển
    Kiểm tra toggle phí vận chuyển đồng giá đang bật
    Check nhập tiền là số >0 và <13 ký tự
    Click button lưu thay đổi thiết lập phí vận chuyển
    Mở web-order    ${website}    ${browser}
    Thêm hàng hóa vào giỏ hàng và click button xác nhận đơn để đi đến màn xác nhận đơn hàng     ${ten_hh_kv}
    Cập nhật thông tin nhận hàng
    Kiểm tra hiển thị đúng phí vận chuyển tại màn xác nhận đơn hàng    ${so_tien}
    Click button Đặt giao hàng và kiểm tra màn hình chuyển sang màn chi tiết đơn hàng
    Kiểm tra hiển thị đúng phí vận chuyển tại màn chi tiết đơn hàng    ${so_tien}
    [Teardown]    run keywords    Switch Browser    1
    ...    AND    Xóa số tiền, tắt toggle phí vận chuyển đồng giá và click Lưu thay đổi
    ...    AND    close all browsers

#Màn xác nhận đơn hàng - check phí giao hàng - Check thiết lập phí giao hàng mặc định
##    [Tags]    web_order     weborder_30     FnB    dev    staging    live
#    Mở web-order    ${website}    ${browser}
#    Thêm hàng hóa vào giỏ hàng và click button xác nhận đơn để đi đến màn xác nhận đơn hàng     ${ten_hh_kv}
#    Cập nhật thông tin nhận hàng
##    Kiểm tra hiển thị thông báo cửa hàng gọi điện lại xác nhận chi phí trong màn xác nhận đơn hàng
#    Mở admin merchant FnB trong tab mới
#    Click menu cài đặt hiển thị
#    Click menu thiết lập phí vận chuyển
#    Kiểm tra toggle phí vận chuyển đồng giá đang bật
#    Check nhập tiền là số >0 và <13 ký tự
#    Click button lưu thay đổi thiết lập phí vận chuyển
#    @{windows}                          get window handles
#    switch window                       ${windows}[0]
#    Click button Đặt giao hàng
#    Kiểm tra xuất hiện popup thông báo phí vận chuyển thay đổi
#    Click button cập nhật
#    capture page screenshot
#    Kiểm tra hiển thị đúng phí vận chuyển tại màn xác nhận đơn hàng    ${so_tien}
#    switch window                       ${windows}[1]
#    Xóa số tiền, tắt toggle phí vận chuyển đồng giá và click Lưu thay đổi
#    switch window                       ${windows}[0]
#    Click button Đặt giao hàng
#    Kiểm tra xuất hiện popup thông báo phí vận chuyển thay đổi
#    [Teardown]    close all browsers

