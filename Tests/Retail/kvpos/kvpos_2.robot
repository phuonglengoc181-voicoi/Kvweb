*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Kiot_viet/thiet_lap_website.robot
Resource    ../../../Web/Retail/gio_hang.robot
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
    Kiểm tra hiển thị địa chỉ và sdt lên website      1A Yet Kieu - Hoan Kiem - Ha Noi    0989456123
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
    [Teardown]    close all browsers

Thiết lập hiển thị - Checkbox/uncheck hàng hóa dịch vụ - Hiển thị/không hiển thị hàng dịch vụ trên website bán hàng
    [Tags]    kvpos     Pos_16    retail    dev    staging    live
    Đi đến màn hình admin merchant    ${bearertoken}
    Click menu thiết lập hàng hóa
    Tick checkbox hàng hóa dịch vụ
    Click xem website và kiểm tra hiển thị website bán hàng
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả                            ${ten_hh_dich_vu}
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Bỏ tick checkbox hàng hóa dịch vụ
    Đi đến trang chủ
    Nhập tìm kiếm hàng hóa và kiểm tra không có sản phẩm muốn tìm kiếm được hiển thị    ${ten_hh_dich_vu}
    [Teardown]    close all browsers

Thiết lập hiển thị - On/off btn còn hàng trong kho - Hiển thị hàng hóa thỏa màn điều kiện tồn kho trên website bán hàng
    [Tags]    kvpos     Pos_17    retail    dev    staging    live
    Đi đến màn hình admin merchant    ${bearertoken}
    Tắt thiết lập cho phép đặt hàng khi hết tồn kho
    Bật thiết lập trạng thái hàng hóa còn hàng trong kho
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

Thiết lập hiển thị - Đồng bộ thủ công - Đồng bộ hàng hóa còn thiếu lên website
    [Tags]    kvpos     Pos_19    retail    dev    staging    live
    Đi đến màn hình admin merchant    ${bearertoken}
    Click button đồng bộ và kiểm tra đang đồng bộ lên website
    [Teardown]    close all browsers

Thiết lập hiển thị - Chọn bảng giá - Đúng luồng chọn bảng giá
    [Tags]    kvpos     Pos_20    retail    dev    staging    live
    Tạo bảng giá mới áp dụng toàn bộ hệ thống
    Get id hàng hóa theo mã hàng hóa                    ${ma_hh_km_web}
    Thêm mới hàng hóa vào bảng giá qua API              ${ten_bang_gia}      ${ma_hh_km_web}
    Đi đến màn hình admin merchant                      ${bearertoken}
    Chọn bảng giá khuyến mại                            ${ten_bang_gia}
    Mở website                                          ${website}    ${browser}
    Click xem chi tiết hàng hóa trên trang homepage     ${ten_hh_km_web}
    Kiểm tra hiển thị giá khuyến mại, gạch giá bán      ${ten_hh_km_web}     ${%_khuyen_mai}
    [Teardown]    run keywords    close all browsers
    ...    AND    Xóa bảng giá qua API                  ${ten_bang_gia}

Tên miền - Check hiển thị - Đúng UI
    [Tags]    kvpos     Pos_21    retail    dev    staging    live
    Đi đến màn hình admin merchant    ${bearertoken}
    Click menu tên miền
    Check hiển thị đúng UI tên miền
    [Teardown]    close all browsers

Tên miền - Check tên miền mặc định - Đúng tên miền mặc định
    [Tags]    kvpos     Pos_22    retail    dev    staging    live
    Đi đến màn hình admin merchant    ${bearertoken}
    Click menu tên miền
    Kiểm tra hiển thị đúng tên miền mặc định
    [Teardown]    close all browsers

Giao diện cửa hàng - Chợ giao diện - Theme đã áp dụng - Đúng ui, đúng luồng Xem thử từ theme detail
    [Tags]    kvpos     Pos_24    retail    dev    staging    live
    Đi đến màn hình admin merchant    ${bearertoken}
    Click menu chợ giao diện
    Kiểm tra đúng luồng theme đã áp dụng
    [Teardown]    close all browsers

Giao diện cửa hàng - Chợ giao diện - Theme chưa áp dụng
    [Tags]    kvpos     Pos_25    Pos_26    retail    dev    staging    live
    Đi đến màn hình admin merchant    ${bearertoken}
    Click menu chợ giao diện
    Kiểm tra đúng luồng theme chưa áp dụng
    Kiểm tra đúng luồng áp dụng giao diện
    [Teardown]    close all browsers

Giao diện cửa hàng - Giao diện của tôi - Đúng ui, click Khám phá ngay về chợ giao diện
    [Tags]    kvpos     Pos_27    retail    dev    staging    live
    Đi đến màn hình admin merchant    ${bearertoken}
    Click menu giao diện của tôi
    Kiểm tra hiển thị và click btn khám phá thêm về chợ giao diện
    [Teardown]    close all browsers

Quản lý hiển thị - Tìm kiếm hàng hóa - Ẩn hiện hàng hóa
    [Tags]    kvpos     Pos_28      Pos_30     retail    dev    staging    live
    Đi đến màn hình admin merchant                          ${bearertoken}
    Click menu danh sách sản phẩm
    Tìm kiếm sản phẩm trong màn hình danh sách sản phẩm     coca            ${ten_hh_kv}
    Ẩn hàng hóa lên website        ${ten_hh_kv}
    wait element and click         ${button_xem_website_admin_merchant}
    @{windows}        get window handles
    switch window     ${windows}[1]
    Nhập tìm kiếm hàng hóa và kiểm tra không có sản phẩm muốn tìm kiếm được hiển thị    ${ten_hh_kv}
    [Teardown]    run keywords    close all browsers
    ...    AND    Ẩn/hiện sản phẩm lên website         coca     ${ten_hh_kv}      true

Quản lý hiển thị - Áp dụng bộ lọc - chọn hàng hóa
    [Tags]    kvpos     Pos_29      Pos_31     retail    dev    staging    live
    Đi đến màn hình admin merchant                          ${bearertoken}
    Click menu danh sách sản phẩm
    Chọn bộ lọc theo trạng thái             Đang hiển thị trên website
    Kiểm tra đúng luồng chọn hàng hóa
    Chọn bộ lọc theo trạng thái             Bị ẩn khỏi website
    Chọn bộ lọc theo trạng thái             Tất cả
    [Teardown]    close all browsers