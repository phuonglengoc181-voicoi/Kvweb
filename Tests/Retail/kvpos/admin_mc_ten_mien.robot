*** Settings ***
Resource    ../../../Web/Retail/kvpos.robot
Resource    ../../../Web/Retail/theme.robot
Resource    ../../../Web/Retail/admin_merchant_ten_mien.robot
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
    Đi đến màn hình admin merchant
    Click menu tên miền
    Check hiển thị đúng UI tên miền
    [Teardown]    close all browsers

Tên miền - Check tên miền mặc định - Đúng tên miền mặc định
    [Tags]    kvpos     Pos_22    retail    dev    staging    live
    Mở website      ${website}    ${browser}
    Lấy current URL
    close all browsers
    Đi đến màn hình admin merchant
    Click menu tên miền
    Kiểm tra hiển thị đúng tên miền mặc định                ${current_url}
    Kiểm tra click tên miền hiện tại sẽ mở trên tab mới     ${current_url}
    [Teardown]    close all browsers

Tên miền - Thay đổi tên miền
    [Tags]    kvpos     Pos_22.1    retail    dev    staging    live
    Đi đến màn hình admin merchant
    Click menu tên miền
    Click button thay đổi tên miền
    Check hiển thị đúng UI phần tên miền miễn phí do Kiotviet cung cấp
    Thay đổi tên miền miễn phí gicungban.vn do Kiotviet cung cấp
    Click button xem website trên popup và Kiểm tra website đã được thay đổi tên miền
    Kiểm tra UI tên miền xuất hiện tên miền hiện tại là tên miền vừa kết nối    ${ten_mien}
    Click button thay đổi tên miền
    Kiểm tra khi thay đổi tên website thì đề xuất tên miền thay đổi theo
    [Teardown]    close all browsers

