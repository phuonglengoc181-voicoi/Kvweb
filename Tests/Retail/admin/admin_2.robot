*** Settings ***
Resource    ../../../Common/Lib/import.robot
Resource    ../../../Api/import_api.robot
Resource    ../../../Web/Retail/admin.robot
Resource    ../../../Web/Kiot_viet/dang_nhap.robot
Resource    ../../../Web/Kiot_viet/thiet_lap_website.robot
Resource    ../../../Web/Retail/gio_hang.robot
Suite Setup        run keywords    Get BearerToken as suite variable    admin
...                AND    Áp dụng giao diện Mỹ phẩm chính hãng Saki
...                AND    Kiểm tra hàng hóa KV đã được tạo     ${ma_hh_het_hang}     ${ten_hh_het_hang}     Nước ngọt    7000    1000    0
*** Variables ***
${ten_hh_dich_vu}       Coca dịch vụ
${ten_hh_het_hang}      Pepsi chai 390ml
${ma_hh_het_hang}       pepsi390
${ten_hh_km_web}        Chai nước km web
${ma_hh_km_web}         chaikmweb
*** Test Cases ***
Check gian hàng đã xuất bản - click Xem website
    [Tags]    admin     AD_22    retail    dev    staging    live    test
    Đi đến iframe 'Thiết lập website'    ${RETAILER_NAME}     ${retailer_id}     ${bearertoken}
    Click xem website và kiểm tra hiển thị website bán hàng
    [Teardown]    close all browsers

Check gian hàng đã xuất bản - click thiết lập mở rộng
    [Tags]    admin     AD_23    retail    dev    staging    live
    Đi đến iframe 'Thiết lập website'    ${RETAILER_NAME}     ${retailer_id}     ${bearertoken}
    Click thiết lập mở rộng
    @{windows}                          get window handles
    switch window                       ${windows}[1]
    Kiểm tra hiển thị màn hình chợ giao diện
    [Teardown]    close all browsers

Check gian hàng đã xuất bản - click Chia sẻ website
    [Tags]    admin     AD_24    retail    dev    staging    live
    Đi đến iframe 'Thiết lập website'    ${RETAILER_NAME}     ${retailer_id}     ${bearertoken}
    Click chia sẻ website
    Kiểm tra đúng luồng chia sẻ website
    [Teardown]    close all browsers

Check gian hàng đã xuất bản - Checkbox/uncheck hàng hóa dịch vụ
    [Tags]    admin     AD_25    retail    dev    staging    live
    Đi đến iframe 'Thiết lập website'    ${RETAILER_NAME}     ${retailer_id}     ${bearertoken}
    Tick checkbox hàng hóa dịch vụ
    Click xem website và kiểm tra hiển thị website bán hàng
    Nhập tìm kiếm hàng hóa và kiểm tra hiển thị đúng kết quả                            ${ten_hh_dich_vu}
    @{windows}                          get window handles
    switch window                       ${windows}[0]
    Select iframe       ${iframe}
    Bỏ tick checkbox hàng hóa dịch vụ
    Đi đến trang chủ
    Nhập tìm kiếm hàng hóa và kiểm tra không có sản phẩm muốn tìm kiếm được hiển thị    ${ten_hh_dich_vu}
    [Teardown]    close all browsers