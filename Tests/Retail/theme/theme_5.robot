*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Retail/gio_hang.robot
Resource    ../../../Web/Retail/xac_nhan_don_hang.robot
Resource    ../../../Web/Kiot_viet/dang_nhap.robot
Resource    ../../../Web/Retail/admin.robot
Resource    ../../../Web/Retail/kvpos.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
#...                AND    Áp dụng giao diện Tạp hóa MINIMARK
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_kv}     ${ten_hh_kv}     Nước ngọt    7000    6500
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_het_hang}     ${ten_hh_het_hang}     Nước ngọt    7000    1000    0
*** Variables ***
${ma_hh_kv}                         coca500
${ten_hh_kv}                        Coca chai 500ml
${ten_danh_muc}                     Nước ngọt
${ma_hh_het_hang}                   pepsi390
${ten_hh_het_hang}                  Pepsi chai 390ml
${ten_hh_km_web}                    Chai nước km web
${ma_hh_km_web}                     chaikmweb
*** Test Cases ***
Thêm, sửa, xóa thông tin hàng hóa
    [Tags]    theme     Theme_70    retail    dev    staging    live    sync    price
    Mở website      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả                ${ten_hh_kv}
    Click sản phẩm tìm kiếm và kiểm tra hiển thị màn detail của sản phẩm    ${ten_hh_kv}
    Thay đổi giá sản phẩm KV                                                ${ma_hh_kv}
    Kiểm tra giá hàng hóa đã update                                         ${ten_hh_kv}        ${gia_ban}
    [Teardown]    close all browsers

Sửa trạng thái hàng hóa
    [Tags]    theme     Theme_71    retail    dev    staging    live    sync
    Mở website      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả                ${ten_hh_kv}
    Sửa trạng thái hàng hóa                                                 ${ma_hh_kv}     false
    Đi đến trang chủ
    Kiểm tra hệ thống đồng bộ và không có sản phẩm muốn tìm kiếm được hiển thị      ${ten_hh_kv}
    [Teardown]    run keywords      close all browsers
    ...    AND    Sửa trạng thái hàng hóa                                   ${ma_hh_kv}     true

Kiểm tra tính năng xem tất cả danh mục trên website
    [Tags]    theme     Theme_72.1    retail    dev    staging    live    sync    category
    Mở website      ${website}    ${browser}
    Xem tất cả danh mục sản phẩm và kiểm tra danh mục sản phẩm hiển thị trên website       ${ten_danh_muc}
    [Teardown]    run keywords      close all browsers

Thêm, sửa, xóa danh mục hàng hóa
    [Tags]    theme     Theme_72    retail    dev    staging    live    sync    category
    Tạo nhóm hàng
    Kiểm tra hàng hóa KV đã được tạo     mahhrandom123     hhkv add category     ${ten_nhom_hang}
    Mở website      ${website}    ${browser}
    Xem tất cả danh mục sản phẩm và kiểm tra danh mục sản phẩm hiển thị trên website       ${ten_nhom_hang}
    Sửa nhóm hàng       ${ten_nhom_hang}      ten_nhom_hang_moi
    Đi đến trang chủ
    Xem tất cả danh mục sản phẩm và kiểm tra danh mục sản phẩm hiển thị trên website        Ten_nhom_hang_moi
    Delete product thr API    mahhrandom123
    Xóa nhóm hàng       ten_nhom_hang_moi
    Đi đến trang chủ
    Xem tất cả danh mục sản phẩm và kiểm tra không có danh mục sản phẩm hiển thị trên website        Ten_nhom_hang_moi
    [Teardown]    run keywords      close all browsers
    ...    AND    Kiểm tra hàng hóa KV đã xóa    mahhrandom123
    ...    AND    Kiểm tra nhóm hàng đã được xóa      ${ten_nhom_hang}
    ...    AND    Kiểm tra nhóm hàng đã được xóa      ten_nhom_hang_moi

Thêm, sửa, xóa bảng giá
    [Tags]    theme     Theme_73    retail    dev    staging    live    sync    pricebook
    Tạo bảng giá áp dụng toàn bộ hệ thống
    Chọn bảng giá khuyến mại trong thiết lập hàng hóa                ${ten_bang_gia}
    Kiểm tra bảng giá khuyến mại đang áp dụng trong thiết lập hàng hóa theo tên bảng giá       ${ten_bang_gia}
    Sửa bảng giá    ${ten_bang_gia}    doi_ten_bang_gia_1    ${compare_start_date}   ${compare_end_date}
    Kiểm tra bảng giá khuyến mại đang áp dụng trong thiết lập hàng hóa theo tên bảng giá      doi_ten_bang_gia_1
    Xóa bảng giá qua API    doi_ten_bang_gia_1
    Kiểm tra chưa chọn bảng giá khuyến mại trong thiết lập hàng hóa
    [Teardown]    run keywords      close all browsers
    ...    AND    Kiểm tra bảng giá đã được xóa    ${ten_bang_gia}
    ...    AND    Kiểm tra bảng giá đã được xóa    doi_ten_bang_gia_1

Check thay đổi bảng giá bán
    [Documentation]    Testcase này check thay đổi giá sản phẩm khi áp dụng bảng giá bán khác từ chi nhánh đồng bộ
    [Tags]    theme     Theme_73.1    retail    dev    staging    live    sync    pricebook
    Tạo bảng giá áp dụng toàn bộ hệ thống
    Thêm mới hàng hóa vào bảng giá qua API              ${ten_bang_gia}      ${ma_hh_km_web}
    Mở website      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả                 ${ten_hh_km_web}
    Click sản phẩm tìm kiếm và kiểm tra hiển thị màn detail của sản phẩm     ${ten_hh_km_web}
    Lấy giá của sản phẩm hiển thị ở màn hình detail sản phẩm                 ${ten_hh_km_web}
    Chọn bảng giá bán từ chi nhánh đồng bộ trong thiết lập đồng bộ           ${ten_bang_gia}
    Kiểm tra gía bán sản phẩm trên hiển thị ở màn hình detail sản phẩm thay đổi theo bảng giá thiết lập    ${ten_hh_km_web}    ${price}
    [Teardown]    run keywords      close all browsers
    ...    AND    Kiểm tra bảng giá đã được xóa    ${ten_bang_gia}

Áp dụng bảng giá km < giá bán
    [Tags]    theme     Theme_74    retail    dev        live    sync    pricebook
    Tạo bảng giá áp dụng toàn bộ hệ thống
    Get id hàng hóa theo mã hàng hóa            ${ma_hh_km_web}
    Thêm mới hàng hóa vào bảng giá qua API      ${ten_bang_gia}      ${ma_hh_km_web}
    Chọn bảng giá khuyến mại trong thiết lập hàng hóa                ${ten_bang_gia}
    Mở website                                  ${website}    ${browser}
    Click xem chi tiết hàng hóa trên trang homepage     ${ten_hh_km_web}
    Kiểm tra hiển thị giá khuyến mại, gạch giá bán      ${ten_hh_km_web}     ${%_khuyen_mai}
    Sửa bảng giá       ${ten_bang_gia}      ${ten_bang_gia}     ${compare_start_date}   ${compare_end_date}
    reload page
    Kiểm tra hiển thị giá bán, không hiển thị giá khuyến mại    ${ten_hh_km_web}
    [Teardown]    run keywords    close all browsers
    ...    AND    Xóa bảng giá qua API                      ${ten_bang_gia}

*** Keywords ***
Tạo bảng giá áp dụng toàn bộ hệ thống
    [Arguments]    ${ten_bang_gia}=random      ${oparation}=-      ${%_giam_gia}=-20     ${IsPlusSign}=false
    ${response}    Tạo bảng giá mới áp dụng toàn bộ hệ thống    ${ten_bang_gia}     ${oparation}      ${%_giam_gia}     ${IsPlusSign}
    ${compare_start_date}    get value from json    ${response.json()}    $..CompareStartDate
    ${compare_end_date}    get value from json    ${response.json()}    $..CompareEndDate
    set test variable    ${compare_start_date}    ${compare_start_date}[0]
    set test variable    ${compare_end_date}      ${compare_end_date}[0]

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

Lấy giá của sản phẩm hiển thị ở màn hình detail sản phẩm
    [Arguments]    ${ten_sp}
    ${price}    wait element and get text    //*[text()='${ten_sp}']/parent::div/following-sibling::div/p/span
    set test variable    ${price}     ${price}

Kiểm tra gía bán sản phẩm trên hiển thị ở màn hình detail sản phẩm thay đổi theo bảng giá thiết lập
    [Arguments]    ${ten_sp}        ${price}
    FOR    ${i}    IN RANGE    ${retry}
        reload page
        wait until page finish loading
        ${price_new}    wait element and get text    //*[text()='${ten_sp}']/parent::div/following-sibling::div/p/span
        ${check}    run keyword and return status    should not be equal    ${price_new}    ${price}
        exit for loop if    ${check}
        run keyword if      '${i}'=='4'    fail    giá sản phẩm không đồng bộ theo bảng giá mới
    END
