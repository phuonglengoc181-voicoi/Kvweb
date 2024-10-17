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
*** Variables ***
${ma_hh_kv}             coca500
${ten_hh_kv}            Coca chai 500ml
${ten_danh_muc}         Nước ngọt
${ma_hh_het_hang}       pepsi390
${ten_hh_het_hang}      Pepsi chai 390ml
${ten_hh_km_web}        Chai nước km web
${ma_hh_km_web}         chaikmweb
*** Test Cases ***
Check màn home hiển thị đúng UI
    [Tags]    theme     Theme_01    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Kiểm tra giao diện hiển thị đúng UI
    [Teardown]  run keywords    capture page screenshot
    ...    AND    close all browsers

Kiểm tra thẻ OG để hiện thị nội dung khi chia sẻ trên các mạng xã hội
    [Tags]    theme     Theme_01.1    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    kiểm tra sự tồn tại của các thẻ og để hiển thị nội dung khi chia sẽ trên các mạng xã hội
    Đi đến trang danh mục sản phẩm bằng việc click vào tên danh mục trong danh mục sản phẩm    ${ten_danh_muc}
    kiểm tra sự tồn tại của các thẻ og để hiển thị nội dung khi chia sẽ trên các mạng xã hội
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả                ${ten_hh_kv}
    Click sản phẩm tìm kiếm và kiểm tra hiển thị màn detail của sản phẩm    ${ten_hh_kv}
    kiểm tra sự tồn tại của các thẻ og để hiển thị nội dung khi chia sẽ trên các mạng xã hội
    [Teardown]    close all browsers

Check luồng tìm kiếm - nhập tìm kiếm hàng hóa - Check tìm kiếm gần đây
    [Tags]    theme     Theme_02    Theme_03    Theme_04    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả             ${ten_hh_kv}
    Tìm kiếm gần đây và kiểm tra hiển thị đúng kết quả                   ${ten_hh_kv}
    [Teardown]    close all browsers

Check mua hàng từ luồng tìm kiếm > Click btn chọn mua hàng hóa đơn
    [Tags]    theme     Theme_05    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_kv}
    [Teardown]    close all browsers

Hiển thị màn detail của sản phẩm tìm kiếm
    [Tags]    theme     Theme_07    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả                ${ten_hh_kv}
    Click sản phẩm tìm kiếm và kiểm tra hiển thị màn detail của sản phẩm    ${ten_hh_kv}
    [Teardown]    close all browsers

Check hiển thị thông tin gian hàng
    [Tags]    theme     Theme_08    retail    dev    staging    live
    Lấy thông tin địa chỉ và sdt của gian hàng
    Mở website      ${website}    ${browser}
    Click xem chi tiết hệ thống cửa hàng
    Kiểm tra hiển thị đúng thông tin gian hàng được đồng bộ qua giống với thông tin ở admin merchant    ${address}    ${phone}
    [Teardown]    close all browsers

Check list danh mục - CLick tên danh mục
    [Tags]    theme     Theme_09    retail    dev    staging    live    test_job
    Mở website      ${website}    ${browser}
    Đi đến trang danh mục sản phẩm bằng việc click vào tên danh mục trong danh mục sản phẩm    ${ten_danh_muc}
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