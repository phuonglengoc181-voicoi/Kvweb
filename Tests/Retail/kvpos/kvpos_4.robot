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
Tên miền - Check hiển thị - Đúng UI
    [Tags]    kvpos     Pos_21    retail    dev    staging    live
    Đi đến màn hình admin merchant    ${bearertoken}
    Click menu tên miền
    Check hiển thị đúng UI tên miền
    [Teardown]    close all browsers

Tên miền - Check tên miền mặc định - Đúng tên miền mặc định
    [Tags]    kvpos     Pos_22    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Lấy current URL
    Đi đến màn hình admin merchant    ${bearertoken}
    Click menu tên miền
    Kiểm tra hiển thị đúng tên miền mặc định        ${current_url}
    [Teardown]    close all browsers

Giao diện cửa hàng - Chợ giao diện - Theme đã áp dụng - Đúng ui, đúng luồng Xem thử từ theme detail
    [Tags]    kvpos     Pos_24    retail    dev    staging    live
    Đi đến màn hình admin merchant    ${bearertoken}
    Click menu kho giao diện
    Kiểm tra đúng luồng theme đã áp dụng
    [Teardown]    close all browsers

Giao diện cửa hàng - Chợ giao diện - Theme chưa áp dụng
    [Tags]    kvpos     Pos_25    Pos_26    retail    dev    staging    live
    Đi đến màn hình admin merchant    ${bearertoken}
    Click menu kho giao diện
    Kiểm tra đúng luồng theme chưa áp dụng
    Kiểm tra đúng luồng áp dụng giao diện
    [Teardown]      run keywords    close all browsers
    ...    AND      Áp dụng giao diện Tạp hóa MINIMARK