*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Retail/gio_hang.robot
Resource    ../../../Web/Retail/xac_nhan_don_hang.robot
Resource    ../../../Web/Kiot_viet/dang_nhap.robot
Resource    ../../../Web/Retail/admin.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
#...                AND    Áp dụng giao diện Tạp hóa MINIMARK
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_kv}     ${ten_hh_kv}     Nước ngọt    7000    6500
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_het_hang}     ${ten_hh_het_hang}     Nước ngọt    7000    1000    0
...                AND    Bật/tắt tính năng nhận tại cửa hàng
*** Variables ***
${ma_hh_kv}                         coca500
${ten_hh_kv}                        Coca chai 500ml
${ten_danh_muc}                     Nước ngọt
${ma_hh_het_hang}                   pepsi390
${ten_hh_het_hang}                  Pepsi chai 390ml
${ten_hh_km_web}                    Chai nước km web
${ma_hh_km_web}                     chaikmweb
${ma_hh_dich_vu}                    cocadichvu
${ten_hh_dich_vu}                   Coca dịch vụ
*** Test Cases ***
Cài đặt hiển thị hàng hóa và đặt hàng - hàng hóa dịch vụ
    [Tags]    theme     Theme_75      Theme_76     retail    dev    staging    live     sync
    #Kiểm tra hh dịch vụ đã được tạo
    Cài đặt hiển thị : tích chọn hàng hóa dịch vụ
    Mở website      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả             ${ten_hh_dich_vu}
    Cài đặt hiển thị : không tích chọn hàng hóa dịch vụ
    Đi đến trang chủ
    Nhập tìm kiếm hàng hóa và kiểm tra không có sản phẩm muốn tìm kiếm được hiển thị             ${ten_hh_dich_vu}
    [Teardown]    close all browsers

Cài đặt hiển thị hàng hóa và đặt hàng - trạng thái hàng hóa
    [Tags]    theme     Theme_77      Theme_78      Theme_79      Theme_80     retail    dev    staging    live     sync
    Mở website      ${website}    ${browser}
    Thiết lập hiển thị hàng hóa và đặt hàng
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng           ${ten_hh_het_hang}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng           ${ten_hh_kv}
    Đi đến trang chủ
    Kiểm tra tắt cho phép đặt hàng khi hết tồn kho
    Nhập tìm kiếm hàng hóa và kiểm tra không có sản phẩm muốn tìm kiếm được hiển thị    ${ten_hh_het_hang}
    Kiểm tra tắt cho phép đặt hàng khi hết tồn kho
    Kiểm tra hiển thị sản phẩm không có sẵn trong giỏ hàng      ${ten_hh_het_hang}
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

Cài đặt hiển thị : tích chọn hàng hóa dịch vụ
    [Arguments]    ${chi_hien_thi_sp_con_hang_trong_kho}=false         ${dat_hang_khi_het_ton_kho}=true     ${hien_thi_sl_co_san}=false        ${product_type_displayed}=2,3
    Thiết lập hiển thị hàng hóa và đặt hàng    ${chi_hien_thi_sp_con_hang_trong_kho}         ${dat_hang_khi_het_ton_kho}        ${hien_thi_sl_co_san}       ${product_type_displayed}

Cài đặt hiển thị : không tích chọn hàng hóa dịch vụ
    [Arguments]    ${chi_hien_thi_sp_con_hang_trong_kho}=false         ${dat_hang_khi_het_ton_kho}=true     ${hien_thi_sl_co_san}=false        ${product_type_displayed}=2
    Thiết lập hiển thị hàng hóa và đặt hàng    ${chi_hien_thi_sp_con_hang_trong_kho}         ${dat_hang_khi_het_ton_kho}        ${hien_thi_sl_co_san}       ${product_type_displayed}