*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Kiot_viet/thiet_lap_website.robot
Resource    ../../../Web/Retail/gio_hang.robot
Resource    ../../../Api/api_retail_products.robot
Resource    ../../../Web/Retail/admin_merchant_danh_sach_san_pham.robot

Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_kv}     ${ten_hh_kv}     Nước ngọt    7000    6500
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_het_hang}     ${ten_hh_het_hang}     Nước ngọt    7000    1000    0
*** Variables ***
${ma_hh_kv}             coca390
${ten_hh_kv}            Coca chai 390ml
${handler_id_coca390}   64b65326a19cb5a7860eacf7
${ten_danh_muc}         Nước ngọt
${ma_hh_het_hang}       pepsi390
${ten_hh_het_hang}      Pepsi chai 390ml
${ten_hh_km_web}        Chai nước km web
${ma_hh_km_web}         chaikmweb
${ten_hh_dich_vu}       Coca dịch vụ
${ten_hh_combo}         Combo test onboarding
*** Test Cases ***
Thiết lập hiển thị - Checkbox/uncheck hàng hóa dịch vụ - Hiển thị/không hiển thị hàng dịch vụ trên website bán hàng
    [Tags]    kvpos     Pos_16    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Mở Thiết lập hàng hóa hiển thị lên website
    Tick checkbox hàng hóa dịch vụ
    Click menu website của tôi
    Click xem website và kiểm tra hiển thị website bán hàng
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả                            ${ten_hh_dich_vu}
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Mở Thiết lập hàng hóa hiển thị lên website
    Bỏ tick checkbox hàng hóa dịch vụ
    Đi đến trang chủ
    Nhập tìm kiếm hàng hóa và kiểm tra không có sản phẩm muốn tìm kiếm được hiển thị    ${ten_hh_dich_vu}
    [Teardown]    close all browsers

Thiết lập hiển thị - On/off btn còn hàng trong kho - Hiển thị hàng hóa thỏa màn điều kiện tồn kho trên website bán hàng
    [Tags]    kvpos     Pos_17    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Mở Thiết lập hàng hóa hiển thị lên website
    Tắt thiết lập cho phép khách đặt mua khi hết hàng
    Mở Thiết lập hàng hóa hiển thị lên website
    Bật thiết lập Ẩn hàng hóa đã hết lên website
    Mở website                                                                          ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra không có sản phẩm muốn tìm kiếm được hiển thị    ${ten_hh_het_hang}
    [Teardown]    close all browsers

Thiết lập hiển thị - On/off btn Cho phép đặt hàng khi hết tồn - Đúng luồng hiển thị hàng hóa và đặt hàng với hàng hóa hết tồn trên trên website bán hàng
    [Tags]    kvpos     Pos_18    retail    dev    staging    live
    Thiết lập hiển thị hàng hóa và đặt hàng
    Mở website      ${website}    ${browser}
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_het_hang}
    Tích chọn hàng hóa mua trong giỏ hàng theo tên sản phẩm                               ${ten_hh_het_hang}
    Click mua hàng và kiểm tra hiển thị màn hình xác nhận đơn hàng
    Đi đến trang chủ
    Chọn mua sản phẩm tìm kiếm và kiểm tra sản phẩm đã được thêm vào giỏ hàng             ${ten_hh_het_hang}
    Thiết lập hiển thị hàng hóa và đặt hàng    true    false
    Đi đến trang chủ
    Nhập tìm kiếm hàng hóa và kiểm tra không có sản phẩm muốn tìm kiếm được hiển thị      ${ten_hh_het_hang}
    Click vào menu giỏ hàng
    Kiểm tra hiển thị sản phẩm không có sẵn trong giỏ hàng                                ${ten_hh_het_hang}
    [Teardown]    close all browsers

Thiết lập hiển thị - Chọn bảng giá - Đúng luồng chọn bảng giá
    [Tags]    kvpos     Pos_20    retail    dev    staging    live
    Tạo bảng giá mới áp dụng toàn bộ hệ thống
    Get id hàng hóa theo mã hàng hóa                    ${ma_hh_km_web}
    Thêm mới hàng hóa vào bảng giá qua API              ${ten_bang_gia}     ${ma_hh_km_web}
    Đi đến màn hình admin merchant
    Chọn bảng giá khuyến mại trong thiết lập hàng hóa   ${ten_bang_gia}
    Mở website                                          ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả                ${ten_hh_km_web}
    Click sản phẩm tìm kiếm và kiểm tra hiển thị màn detail của sản phẩm    ${ten_hh_km_web}
    Kiểm tra hiển thị giá khuyến mại, gạch giá bán      ${ten_hh_km_web}    ${%_khuyen_mai}
    [Teardown]    run keywords    close all browsers
    ...    AND    Xóa bảng giá qua API                  ${ten_bang_gia}

Quản lý hiển thị - Tìm kiếm hàng hóa - Ẩn hiện hàng hóa
    [Tags]    kvpos     Pos_28      retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu danh sách hàng hóa
    Tìm kiếm sản phẩm trong màn hình danh sách sản phẩm     ${ma_hh_kv}            ${ten_hh_kv}
    Ẩn hàng hóa lên website        ${ten_hh_kv}
    Click menu website của tôi
    wait element and click         ${button_xem_website_admin_merchant}
    @{windows}        get window handles
    switch window     ${windows}[1]
    Nhập tìm kiếm hàng hóa và kiểm tra không có sản phẩm muốn tìm kiếm được hiển thị    ${ten_hh_kv}
    [Teardown]    run keywords    close all browsers
    ...    AND    Ẩn/hiện sản phẩm lên website         coca     ${ten_hh_kv}      true

Quản lý hiển thị - Check thiết lập giá liên hệ
    [Tags]    kvpos     Pos_30     retail    dev    staging    live
    API hiển thị giá liên hệ                                        ${ten_hh_kv}
    Mở website                                                      ${website}    ${browser}
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả        ${ten_hh_kv}
    Kiểm tra sản phẩm hiển thị giá liên hệ trên website             ${ten_hh_kv}
    API hiển thị giá bán         ${ten_hh_kv}
    reload page
    Kiểm tra sản phẩm hiển thị giá bán trên website                 ${ten_hh_kv}
    [Teardown]    close all browsers

Quản lý hiển thị - Áp dụng bộ lọc - chọn hàng hóa
    [Tags]    kvpos     Pos_29.1     retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu danh sách hàng hóa
    Chọn bộ lọc theo trạng thái             Đang hiển thị trên website
    Kiểm tra đúng luồng chọn hàng hóa
    Chọn bộ lọc theo trạng thái             Đang ẩn trên website
    Kiểm tra bảng danh sách hàng hóa hiển thị đúng hàng hóa theo bộ lọc vừa áp dụng    ${ten_hh_combo}
    Chọn bộ lọc theo trạng thái             Tất cả
    [Teardown]    close all browsers

Danh sách hàng hóa - Sort column
    [Tags]    kvpos     Pos_31      retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu danh sách hàng hóa
    Chọn hiển thị 100/trang
    Click button "có sẵn" để sort icon up - từ thấp đến cao
    Kiểm tra cột có sẵn sắp xếp theo thứ tự tăng dần
    Click button có sẵn để sort icon down - từ cao đến thấp
    Kiểm tra cột có sẵn sắp xếp theo thứ tự giảm dần
    [Teardown]    close all browsers

Danh sách hàng hóa - Bộ lọc - theo hàng hóa, dịch vụ, combo
    [Tags]    kvpos     Pos_29.2      retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu danh sách hàng hóa
    Chọn bộ lọc theo loại hàng    Hàng hóa
    Kiểm tra bảng danh sách hàng hóa hiển thị đúng hàng hóa theo bộ lọc vừa áp dụng    ${ten_hh_kv}
    Clear tất cả bộ lọc trong màn danh sách hàng hóa
    Chọn bộ lọc theo loại hàng    Dịch vụ
    Kiểm tra bảng danh sách hàng hóa hiển thị đúng hàng hóa theo bộ lọc vừa áp dụng    ${ten_hh_dich_vu}
    Clear tất cả bộ lọc trong màn danh sách hàng hóa
    Chọn bộ lọc theo loại hàng    Combo - Đóng gói
    Kiểm tra bảng danh sách hàng hóa hiển thị đúng hàng hóa theo bộ lọc vừa áp dụng    ${ten_hh_combo}
    [Teardown]    close all browsers

Danh sách hàng hóa - Bộ lọc theo tồn kho - còn hàng, hết hàng, tất cả
    [Tags]    kvpos     Pos_29.3      retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu danh sách hàng hóa
    Chọn bộ lọc theo tồn kho    Còn hàng trong kho
    Kiểm tra bảng danh sách hàng hóa hiển thị đúng hàng hóa theo bộ lọc vừa áp dụng    ${ten_hh_kv}
    Chọn bộ lọc theo tồn kho    Hết hàng trong kho
    Kiểm tra bảng danh sách hàng hóa hiển thị đúng hàng hóa theo bộ lọc vừa áp dụng    ${ten_hh_het_hang}
    Chọn bộ lọc theo tồn kho    Tất cả
    Kiểm tra bảng danh sách hàng hóa hiển thị đúng hàng hóa theo bộ lọc vừa áp dụng    ${ten_hh_het_hang}
    Kiểm tra bảng danh sách hàng hóa hiển thị đúng hàng hóa theo bộ lọc vừa áp dụng    ${ten_hh_kv}
    [Teardown]    close all browsers

*** Keywords ***
Kiểm tra bảng danh sách hàng hóa hiển thị đúng hàng hóa theo bộ lọc vừa áp dụng
    [Arguments]    ${ten_sp}
    ${check}    run keyword and return status    wait until element is visible    //p[text()='${ten_sp}']
    ${ten_sp}    run keyword if    '${check}'=='False'    convert to lower case    ${ten_sp}
    run keyword if    '${check}'=='False'    wait until element is visible    //p[text()='${ten_sp}']

Kiểm tra sản phẩm hiển thị giá liên hệ trên website
    [Arguments]    ${ten_sp}
    wait until page contains element    //*[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//button[text()="Liên hệ"]       30s

Kiểm tra sản phẩm hiển thị giá bán trên website
    [Arguments]    ${ten_sp}
    wait until page contains element    //*[text()="${ten_sp}"]/ancestor::div[contains(@class,"MuiGrid-root MuiGrid-item")]//button[text()="Chọn mua"]      30s