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
#    [Tags]    kvpos     Pos_09    retail    dev    staging    live
    [Documentation]    bỏ case này do đổi cơ chế, chờ testcase viết lại
    Đi đến màn hình admin merchant
    Click menu thông tin cửa hàng
    Lấy thông tin tên, địa chỉ và sdt của gian hàng
    Kiểm tra thông tin được đồng bộ từ retail sang khi kích hoạt website    ${name}   ${phone}
    [Teardown]    close all browsers

Thông tin cửa hàng - Thay đổi tên cửa hàng
    [Tags]    kvpos     Pos_10    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu thông tin cửa hàng
    Thay đổi thông tin cửa hàng                                 ${input_textbox_ten_cua_hang}
    Click menu website của tôi
    Click button xem website
    @{windows}                                                  get window handles
    switch window                                               ${windows}[1]
    Kiểm tra tên cửa hàng đồng bộ lên logo text trên theme      ${value}
    [Teardown]    run keywords    switch window                 ${windows}[0]
    ...    AND    Click menu thông tin cửa hàng
    ...    AND    Thay đổi thông tin cửa hàng                   ${input_textbox_ten_cua_hang}       Cửa hàng 14
    ...    AND    close all browsers

Thông tin cửa hàng - Thay đổi thông tin liên hệ và kiểm tra hiển thị liên hệ mới lên chân trang
    [Tags]    kvpos     Pos_11     retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu thông tin cửa hàng
    Thay đổi thông tin cửa hàng       ${input_textbox_so_dien_thoai}       0989456123
    Thay đổi thông tin cửa hàng       ${input_textbox_zalo}                0989456123
    Thay đổi thông tin cửa hàng       ${input_textbox_facebook}            https://www.facebook.com/123
    Thay đổi thông tin cửa hàng       ${input_textbox_email}               123@gmail.com
    Mở website      ${website}    ${browser}
    Kiểm tra hiển thị sdt lên header website          0989456123
    Kiểm tra hiển thị zalo lên chân trang website     0989456123
    Kiểm tra hiển thị sdt lên chân trang website      0989456123
    Kiểm tra hiển thị link facebook lên chân trang website                 https://www.facebook.com/123
    Kiểm tra hiển thị link email lên chân trang website                    123@gmail.com
    [Teardown]    run keywords      Đi đến màn hình admin merchant
    ...    AND    Click menu thông tin cửa hàng
    ...    AND    Thay đổi thông tin cửa hàng       ${input_textbox_so_dien_thoai}       0355771199
    ...    AND    Thay đổi thông tin cửa hàng       ${input_textbox_zalo}                0355771199
    ...    AND    Thay đổi thông tin cửa hàng       ${input_textbox_facebook}            https://www.facebook.com/456
    ...    AND    Thay đổi thông tin cửa hàng       ${input_textbox_email}               456@gmail.com
    ...    AND    close all browsers

Thiết lập hiển thị - Check hiển thị - Đúng UI
    [Tags]    kvpos     Pos_15    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Kiểm tra giao diện hiển thị đúng UI
    [Teardown]  run keywords    capture page screenshot
    ...    AND    close all browsers

*** Keywords ***
Kiểm tra tên cửa hàng đồng bộ lên logo text trên theme
    [Arguments]    ${ten_cua_hang}
    FOR    ${i}    IN RANGE    ${retry}
        ${check}    run keyword and return status    wait until page contains element     //div[@id='section-header']//*[text()='${ten_cua_hang}']       15s
        exit for loop if    ${check}
        reload page
    END