*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Retail/gio_hang.robot
Resource    ../../../Web/Retail/xac_nhan_don_hang.robot
Resource    ../../../Web/Kiot_viet/dang_nhap.robot
Resource    ../../../Web/Retail/admin.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Áp dụng giao diện Tạp hóa MINIMARK
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_kv}     ${ten_hh_kv}     Nước ngọt    7000    6500
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_het_hang}     ${ten_hh_het_hang}     Nước ngọt    7000    1000    0
...                AND    Thay đổi config trong thiết lập cửa hàng       SellAllowOrder       ${True}    # Bật tính năng đặt hàng trong Thiết lập cửa hàng
...                AND    Bật/tắt tính năng nhận tại cửa hàng
*** Variables ***
${ma_hh_kv}             coca390
${ten_hh_kv}            Coca chai 390ml
${handler_id_coca390}   64b65326a19cb5a7860eacf7
${ten_danh_muc}         Nước ngọt
${ma_hh_het_hang}       pepsi390
${ten_hh_het_hang}      Pepsi chai 390ml
${ten_hh_km_web}        Chai nước km web
${ma_hh_km_web}         chaikmweb
*** Test Cases ***
Màn giỏ hàng - Check hiển thị
    [Tags]    theme     Theme_39    Theme_40    retail    dev    staging    live    cart
    Điều chỉnh thứ tự cho nhóm hàng Nước ngọt lên đầu trang
    Thiết lập hiển thị hàng hóa và đặt hàng
    Mở website      ${website}    ${browser}
    Kiểm tra đúng luồng chọn mua khi click chọn mua hàng hóa còn hàng ở màn home         ${ten_hh_kv}
#    Kiểm tra hiển thị màn giỏ hàng đúng số lượng, thông tin sản phẩm đã được thêm vào    ${ten_hh_kv}       3
    Đi đến trang chủ
    Kiểm tra đúng luồng chọn mua khi click chọn mua hàng hóa còn hàng ở màn home         ${ten_hh_het_hang}
    Thiết lập hiển thị hàng hóa và đặt hàng    false    false
    reload page
    Kiểm tra hiển thị sản phẩm không có sẵn trong giỏ hàng                               ${ten_hh_het_hang}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                              ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    [Teardown]    run keywords    close all browsers
    ...    AND    Thiết lập hiển thị hàng hóa và đặt hàng    false    true

Màn xác nhận đơn hàng - nhận tại cửa hàng - check hiển thị
    [Tags]    theme     Theme_44    retail    dev    staging    live    order_confirmation
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Kiểm tra hiển thị đúng ui hình thức nhận tại cửa hàng, đúng thông tin sản phẩm chọn mua và hiển thị thông tin địa chỉ cửa hàng    ${ten_hh_kv}
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - nhận tại cửa hàng - check nhập tên khách hàng, sdt và ghi chú
    [Tags]    theme     Theme_45    Theme_46    Theme_47   retail    dev    staging    live     order_confirmation
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Kiểm tra hiển thị validate khi không nhập hoặc nhập sai tên khách hàng và sdt
    Kiểm tra hiển thị khi nhập đúng tên khách hàng và sdt, ghi chú
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - nhận tại cửa hàng - check đặt hàng thành công
    [Tags]    theme     Theme_48    retail    dev    staging    live    order_confirmation
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Điền thông tin khách hàng, chọn hình thức nhận tại cửa hàng
    Click đặt hàng và kiểm tra đặt hàng thành công
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - nhận tại cửa hàng - check đặt hàng khi thay đổi thông tin hàng hóa
    [Tags]    theme     Theme_49    retail    dev    staging    live   order_confirmation
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Điền thông tin khách hàng, chọn hình thức nhận tại cửa hàng
    Thay đổi giá sản phẩm KV                                                              ${ma_hh_kv}
    Kiểm tra hiển thị popup thông báo thay đổi và quay trở lại màn giỏ hàng
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - giao hàng tận nơi - check hiển thị và nhập ghi chú, tên, sdt khách hàng
    [Tags]    theme     Theme_50    Theme_51      Theme_52      Theme_56    retail    dev    staging    sync    live   order_confirmation
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Kiểm tra hiển thị đúng ui hình thức giao hàng tận nơi, đúng thông tin sản phẩm chọn mua và hiển thị thông tin địa chỉ cửa hàng    ${ten_hh_kv}
    Kiểm tra hiển thị validate khi không nhập hoặc nhập sai tên khách hàng và sdt
    Kiểm tra hiển thị khi nhập đúng tên khách hàng và sdt, ghi chú
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - giao hàng tận nơi - check nhập địa chỉ nhận hàng
    [Tags]    theme     Theme_53    Theme_54    Theme_55    retail    dev    staging    live    order_confirmation
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Kiểm tra hiển thị validate khi không nhập địa chỉ
    Kiểm tra hiển thị khi chọn địa chỉ nhận hàng
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - giao hàng tận nơi - click đặt hàng
    [Tags]    theme     Theme_57    retail    dev    staging    live    order_confirmation    order
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Nhập đầy đủ thông tin màn hình thanh toán giao hàng tận nơi
    Click đặt hàng và kiểm tra đặt hàng thành công
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - giao hàng tận nơi - check hiển thị thông báo khi thông tin hàng hóa thay đổi
    [Tags]    theme     Theme_58    retail    dev    staging    live    order_confirmation
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Thay đổi giá sản phẩm KV                                                              ${ma_hh_kv}
    Nhập đầy đủ thông tin màn hình thanh toán giao hàng tận nơi
    Kiểm tra hiển thị popup thông báo thay đổi và quay trở lại màn giỏ hàng
    [Teardown]    close all browsers

Màn xác nhận đơn hàng - giao hàng tận nơi - Check lưu thông tin của đơn hàng trước
    [Tags]    theme     Theme_59    retail    dev    staging    live    order_confirmation
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Nhập đầy đủ thông tin màn hình thanh toán giao hàng tận nơi
    Click đặt hàng và kiểm tra đặt hàng thành công
    Đi đến trang chủ
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_kv}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Kiểm tra thông tin đặt hàng sau được tự động fill lại ở màn hình xác nhận đơn hàng    anh quan nguyen   0901231234      An Giang - Huyện An Phú     Thị trấn An Phú     1A yet kieu
    [Teardown]    close all browsers

*** Keywords ***
Lấy thông tin địa chỉ và sdt của gian hàng
    ${response}    Get thông tin cửa hàng
    ${address}    get value from json    ${response.json()}     $.branch.address
    ${phone}    get value from json    ${response.json()}     $.branch.phone
    set test variable   ${address}    ${address}[0]
    set test variable    ${phone}       ${phone}[0]

Thay đổi giá sản phẩm KV
    [Arguments]     ${ma_sp_kv}     ${gia_ban}=random
    ${price}                  generate random string      2    12345
    ${gia_ban}    set variable if     '${gia_ban}'!='random'     ${gia_ban}    ${price}
    set test variable           ${gia_ban}     ${gia_ban}000
    Update product thr API      none  ${ma_sp_kv}  none  ${gia_ban}   none

Sửa trạng thái hàng hóa
    [Documentation]    ${status}=false : không tích chọn bán trực tiếp
    [Arguments]    ${ma_sp_kv}    ${status}
    Update product thr API      none  ${ma_sp_kv}  none  none   none      ban_truc_tiep=${status}