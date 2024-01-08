*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Api/Fnb/api_access_fnb.robot
Resource    ../../../Web/Fnb/Admin_merchant/admin_merchant_fnb.robot
Resource    ../../../Web/Fnb/Web_order/web_order.robot
Resource    ../../../Web/Fnb/Web_order/weborder_man_xac_nhan_don_hang.robot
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
    Click button Đặt giao hàng
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - Check đơn hàng - Mua hàng khi khi có thay đổi thông tin sản phẩm
    [Tags]    web_order     weborder_27    FnB    dev    staging    live
    Mở web-order    ${website}    ${browser}
    Thêm hàng hóa vào giỏ hàng và click button xác nhận đơn để đi đến màn xác nhận đơn hàng     ${ten_hh_kv}
    Cập nhật thông tin nhận hàng
    [Teardown]    close all browsers


