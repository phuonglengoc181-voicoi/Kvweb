*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Kiot_viet/dang_nhap.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Áp dụng giao diện Tạp hóa MINIMARK
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_kv}         ${ten_hh_kv}         Nước ngọt    7000    6500
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_het_hang}   ${ten_hh_het_hang}   Nước ngọt    7000    1000    0
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_km_web}     ${ten_hh_km_web}     Nước ngọt    7000    1000    1000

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
Check iframe trên MHQL Retail
    [Tags]    kvpos     Pos_01    retail    dev    staging    live    smoke
    Đăng nhập quản lý trên Kiotviet    ${web_url}    ${account}    ${password}
    Click menu Website bán hàng
    Kiểm tra hiển thị iframe trên MHQL Retail        ${iframe}
    [Teardown]    close all browsers

Check phần chung - check gian hàng đã xuất bản - check hiển thị
    [Tags]    kvpos     Pos_05    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Kiểm tra giao diện hiển thị đúng UI
    [Teardown]  run keywords    capture page screenshot
    ...    AND    close all browsers

Check phần chung - check gian hàng đã xuất bản - click btn chia sẻ website
    [Tags]    kvpos     Pos_06    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu website của tôi
    Click chia sẻ website
    Kiểm tra đúng luồng chia sẻ website
    [Teardown]    close all browsers

Check phần chung - check gian hàng đã xuất bản - click btn xem website
    [Tags]    kvpos     Pos_07    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu website của tôi
    Click button xem website
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị website bán hàng
    [Teardown]    close all browsers

#Check phần chung - check gian hàng đã xuất bản - đồng bộ thủ công
#    [Documentation]    bỏ case này vì iframe bỏ nút đồng bộ thủ công
#    [Tags]    kvpos     Pos_08    retail    dev    staging    live
#    Đi đến màn hình admin merchant
#    Click đồng bộ sản phẩm và kiểm tra đang đồng bộ lên website
#    [Teardown]    close all browsers