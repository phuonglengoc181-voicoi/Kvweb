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
Thông tin cửa hàng - Check thông tin mặc định - Thông tin được đồng bộ từ retail sang khi kích hoạt website
    [Tags]    kvpos     Pos_09    retail    dev    staging    live
    Đi đến màn hình admin merchant    ${bearertoken}
    Click menu thông tin cửa hàng
    Lấy thông tin tên, địa chỉ và sdt của gian hàng
    Kiểm tra thông tin được đồng bộ từ retail sang khi kích hoạt website    ${name}      ${address}       ${phone}
    [Teardown]    close all browsers

Thông tin cửa hàng - Thay đổi tên cửa hàng - Hiển thị tên mới ở góc bên Trái KVpos
    [Tags]    kvpos     Pos_10    retail    dev    staging    live
    Đi đến màn hình admin merchant    ${bearertoken}
    Click menu thông tin cửa hàng
    Thay đổi thông tin cửa hàng       ${input_textbox_ten_cua_hang}
    Kiểm tra hiển thị tên mới ở góc bên trái KVpos                  ${value}
    [Teardown]    run keywords    Thay đổi thông tin cửa hàng       ${input_textbox_ten_cua_hang}       Cửa hàng 14
    ...    AND    close all browsers

Thông tin cửa hàng - Thay đổi sdt - Hiển thị sdt lên website
    [Tags]    kvpos     Pos_11      Pos_12      Pos_13    retail    dev    staging    live
    Đi đến màn hình admin merchant    ${bearertoken}
    Click menu thông tin cửa hàng
    Thay đổi thông tin cửa hàng       ${input_textbox_so_dien_thoai}       0989456123
    Thay đổi thông tin cửa hàng       ${input_textbox_dia_chi_cua_hang}       1A Yet Kieu - Hoan Kiem - Ha Noi
    Thay đổi thông tin cửa hàng       ${input_textbox_zalo}                0989456123
    Mở website      ${website}    ${browser}
    Kiểm tra hiển thị địa chỉ và sdt lên website      1A Yet Kieu - Hoan Kiem - Ha Noi    0989456123     0989456123
    [Teardown]    run keywords      Đi đến màn hình admin merchant    ${bearertoken}
    ...    AND    Click menu thông tin cửa hàng
    ...    AND    Thay đổi thông tin cửa hàng       ${input_textbox_so_dien_thoai}       0355771199
    ...    AND    Thay đổi thông tin cửa hàng       ${input_textbox_zalo}                0355771199
    ...    AND    Thay đổi thông tin cửa hàng       ${input_textbox_dia_chi_cua_hang}       1a, Phường Cửa Đông, Hà Nội - Quận Hoàn Kiếm
    ...    AND    close all browsers

Thiết lập hiển thị - Check hiển thị - Đúng UI
    [Tags]    kvpos     Pos_15    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Kiểm tra giao diện hiển thị đúng UI
    [Teardown]  run keyword if test failed    capture page screenshot
    [Teardown]  close all browsers