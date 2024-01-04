*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Kiot_viet/thiet_lap_website.robot
Resource    ../../../Web/Retail/gio_hang.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Áp dụng giao diện Tạp hóa MINIMARK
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
*** Test Cases ***
Giao diện cửa hàng - Giao diện của tôi - Đúng ui, click Khám phá ngay về chợ giao diện
    [Tags]    kvpos     Pos_27    retail    dev    staging    live
    Đi đến màn hình admin merchant    ${bearertoken}
    Click menu chỉnh sửa giao diện
    Kiểm tra hiển thị và click btn khám phá thêm về kho giao diện
    [Teardown]    close all browsers

Quản lý hiển thị - Tìm kiếm hàng hóa - Ẩn hiện hàng hóa
    [Tags]    kvpos     Pos_28      Pos_30     retail    dev    staging    live
    Đi đến màn hình admin merchant                          ${bearertoken}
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

Quản lý hiển thị - Áp dụng bộ lọc - chọn hàng hóa
    [Tags]    kvpos     Pos_29      Pos_31     retail    dev    staging    live
    Đi đến màn hình admin merchant                          ${bearertoken}
    Click menu danh sách hàng hóa
    Chọn bộ lọc theo trạng thái             Đang hiển thị trên website
    Kiểm tra đúng luồng chọn hàng hóa
    Chọn bộ lọc theo trạng thái             Bị ẩn khỏi website
    Chọn bộ lọc theo trạng thái             Tất cả
    [Teardown]    close all browsers